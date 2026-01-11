ALTER TABLE exam_users
DROP
CONSTRAINT fk_exause_on_exam;

CREATE TABLE org_member
(
    org_id  UUID NOT NULL,
    user_id UUID NOT NULL,
    CONSTRAINT pk_org_member PRIMARY KEY (org_id, user_id)
);

CREATE TABLE organization
(
    id         UUID         NOT NULL,
    version    BIGINT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    deleted    BOOLEAN      NOT NULL,
    deleted_at TIMESTAMP WITHOUT TIME ZONE,
    name       VARCHAR(180) NOT NULL,
    slug       VARCHAR(80)  NOT NULL,
    owner_id   UUID         NOT NULL,
    CONSTRAINT pk_organization PRIMARY KEY (id)
);

CREATE TABLE user_account
(
    id         UUID         NOT NULL,
    version    BIGINT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    deleted    BOOLEAN      NOT NULL,
    deleted_at TIMESTAMP WITHOUT TIME ZONE,
    username   VARCHAR(40)  NOT NULL,
    email      VARCHAR(120) NOT NULL,
    full_name  VARCHAR(160) NOT NULL,
    status     VARCHAR(20)  NOT NULL,
    CONSTRAINT pk_user_account PRIMARY KEY (id)
);

CREATE TABLE user_profile
(
    id          UUID    NOT NULL,
    version     BIGINT,
    created_at  TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    updated_at  TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    deleted     BOOLEAN NOT NULL,
    deleted_at  TIMESTAMP WITHOUT TIME ZONE,
    account_id  UUID    NOT NULL,
    birth_date  date,
    phone       VARCHAR(30),
    country     VARCHAR(255),
    city        VARCHAR(255),
    line1       VARCHAR(255),
    postal_code VARCHAR(255),
    CONSTRAINT pk_user_profile PRIMARY KEY (id)
);

CREATE TABLE work_item
(
    id              UUID         NOT NULL,
    version         BIGINT,
    created_at      TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    updated_at      TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    deleted         BOOLEAN      NOT NULL,
    deleted_at      TIMESTAMP WITHOUT TIME ZONE,
    organization_id UUID         NOT NULL,
    code            VARCHAR(30)  NOT NULL,
    title           VARCHAR(240) NOT NULL,
    description     VARCHAR(8000),
    type            VARCHAR(20)  NOT NULL,
    status          VARCHAR(20)  NOT NULL,
    priority        VARCHAR(20)  NOT NULL,
    reporter_id     UUID         NOT NULL,
    assignee_id     UUID,
    parent_id       UUID,
    due_at          TIMESTAMP WITHOUT TIME ZONE,
    estimate_hours  DECIMAL(10, 2),
    CONSTRAINT pk_work_item PRIMARY KEY (id)
);

CREATE TABLE work_item_dependency
(
    depends_on_id UUID NOT NULL,
    work_item_id  UUID NOT NULL,
    CONSTRAINT pk_work_item_dependency PRIMARY KEY (depends_on_id, work_item_id)
);

CREATE TABLE work_item_label
(
    work_item_id UUID        NOT NULL,
    label        VARCHAR(40) NOT NULL
);

CREATE TABLE work_item_watcher
(
    user_id      UUID NOT NULL,
    work_item_id UUID NOT NULL,
    CONSTRAINT pk_work_item_watcher PRIMARY KEY (user_id, work_item_id)
);

ALTER TABLE org_member
    ADD CONSTRAINT uk_org_member_pair UNIQUE (org_id, user_id);

ALTER TABLE organization
    ADD CONSTRAINT uk_org_slug UNIQUE (slug);

ALTER TABLE user_profile
    ADD CONSTRAINT uk_profile_account UNIQUE (account_id);

ALTER TABLE user_account
    ADD CONSTRAINT uk_user_email UNIQUE (email);

ALTER TABLE user_account
    ADD CONSTRAINT uk_user_username UNIQUE (username);

ALTER TABLE work_item
    ADD CONSTRAINT uk_wi_org_code UNIQUE (organization_id, code);

ALTER TABLE work_item_dependency
    ADD CONSTRAINT uk_wid_pair UNIQUE (work_item_id, depends_on_id);

ALTER TABLE work_item_watcher
    ADD CONSTRAINT uk_wiw_pair UNIQUE (work_item_id, user_id);

CREATE INDEX ix_org_deleted ON organization (deleted);

CREATE INDEX ix_user_deleted ON user_account (deleted);

CREATE INDEX ix_user_status ON user_account (status);

CREATE INDEX ix_wi_deleted ON work_item (deleted);

CREATE INDEX ix_wi_status ON work_item (status);

ALTER TABLE organization
    ADD CONSTRAINT FK_ORG_OWNER FOREIGN KEY (owner_id) REFERENCES user_account (id);

CREATE INDEX ix_org_owner ON organization (owner_id);

ALTER TABLE user_profile
    ADD CONSTRAINT FK_PROFILE_ACCOUNT FOREIGN KEY (account_id) REFERENCES user_account (id);

ALTER TABLE work_item
    ADD CONSTRAINT FK_WI_ASSIGNEE FOREIGN KEY (assignee_id) REFERENCES user_account (id);

CREATE INDEX ix_wi_assignee ON work_item (assignee_id);

ALTER TABLE work_item
    ADD CONSTRAINT FK_WI_ORG FOREIGN KEY (organization_id) REFERENCES organization (id);

CREATE INDEX ix_wi_org ON work_item (organization_id);

ALTER TABLE work_item
    ADD CONSTRAINT FK_WI_PARENT FOREIGN KEY (parent_id) REFERENCES work_item (id);

CREATE INDEX ix_wi_parent ON work_item (parent_id);

ALTER TABLE work_item
    ADD CONSTRAINT FK_WI_REPORTER FOREIGN KEY (reporter_id) REFERENCES user_account (id);

ALTER TABLE org_member
    ADD CONSTRAINT fk_org_member_org FOREIGN KEY (org_id) REFERENCES organization (id);

ALTER TABLE org_member
    ADD CONSTRAINT fk_org_member_org9sxzeE FOREIGN KEY (user_id) REFERENCES user_account (id);

ALTER TABLE work_item_dependency
    ADD CONSTRAINT fk_wid_item FOREIGN KEY (work_item_id) REFERENCES work_item (id);

ALTER TABLE work_item_dependency
    ADD CONSTRAINT fk_wid_item02OE4F FOREIGN KEY (depends_on_id) REFERENCES work_item (id);

ALTER TABLE work_item_label
    ADD CONSTRAINT fk_wil_item FOREIGN KEY (work_item_id) REFERENCES work_item (id);

ALTER TABLE work_item_watcher
    ADD CONSTRAINT fk_wiw_item FOREIGN KEY (work_item_id) REFERENCES work_item (id);

ALTER TABLE work_item_watcher
    ADD CONSTRAINT fk_wiw_itemIb7GNV FOREIGN KEY (user_id) REFERENCES user_account (id);

DROP TABLE exam CASCADE;

DROP TABLE exam_users CASCADE;

DROP TABLE users CASCADE;
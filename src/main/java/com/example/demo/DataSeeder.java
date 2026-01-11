package com.example.demo;


import com.example.demo.entity.AppUser;
import com.example.demo.entity.Role;
import com.example.demo.repository.RoleRepository;
import com.example.demo.repository.UserRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

@Component
public class DataSeeder implements CommandLineRunner {

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final PasswordEncoder passwordEncoder;

    public DataSeeder(UserRepository userRepository,
                      RoleRepository roleRepository,
                      PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public void run(String... args) {
        // 1) Rolları hazırla
        Role roleAdmin = roleRepository.findByName("ROLE_ADMIN")
                .orElseGet(() -> roleRepository.save(new Role("ROLE_ADMIN")));

        Role roleUser = roleRepository.findByName("ROLE_USER")
                .orElseGet(() -> roleRepository.save(new Role("ROLE_USER")));

        // 2) İlk admin user
        if (!userRepository.existsByUsername("camalcvdv")) {
            AppUser admin = new AppUser();
            admin.setUsername("camalcvdv");
            admin.setPasswordHash(passwordEncoder.encode("camal123")); // dəyişə bilərsən

            admin.getRoles().add(roleUser); // istəsən çıxar

            userRepository.save(admin);
            System.out.println("[DataSeeder]  user yaradıldı: camalcvdv / camal123");
        }

        if (!userRepository.existsByUsername("admin")){
            AppUser user = new AppUser();
            user.setUsername("admin");
            user.setPasswordHash(passwordEncoder.encode("admin123"));

            user.getRoles().add(roleAdmin);

            userRepository.save(user);
            System.out.println("[DataSeeder]  user yaradıldı: admin / admin123");

        }
    }
}

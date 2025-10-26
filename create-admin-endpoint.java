// Add this endpoint to your AdminController.java for easy admin creation
// This provides a REST API to create admin users

@PostMapping("/create-admin")
public ResponseEntity<?> createAdminUser(@RequestBody Map<String, String> adminData) {
    try {
        String email = adminData.get("email");
        String password = adminData.get("password");
        String firstName = adminData.get("firstName");
        String lastName = adminData.get("lastName");
        
        // Validate required fields
        if (email == null || password == null) {
            Map<String, String> error = new HashMap<>();
            error.put("error", "Email and password are required");
            return ResponseEntity.badRequest().body(error);
        }
        
        // Check if user already exists
        if (userRepository.existsByEmail(email)) {
            Map<String, String> error = new HashMap<>();
            error.put("error", "User already exists with email: " + email);
            return ResponseEntity.badRequest().body(error);
        }
        
        // Create admin user
        User adminUser = new User();
        adminUser.setFirstName(firstName != null ? firstName : "Admin");
        adminUser.setLastName(lastName != null ? lastName : "User");
        adminUser.setEmail(email);
        adminUser.setPassword(passwordEncoder.encode(password));
        adminUser.setCompanyName("Horizop Energy");
        adminUser.setRole(Role.ADMIN);
        adminUser.setEmailVerified(true);
        adminUser.setCreatedAt(LocalDateTime.now());
        adminUser.setUpdatedAt(LocalDateTime.now());
        
        // Save admin user
        User savedUser = userRepository.save(adminUser);
        
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Admin user created successfully");
        response.put("user", savedUser);
        response.put("loginCredentials", Map.of(
            "email", email,
            "password", password
        ));
        
        return ResponseEntity.ok(response);
        
    } catch (Exception e) {
        Map<String, String> error = new HashMap<>();
        error.put("error", "Failed to create admin user: " + e.getMessage());
        return ResponseEntity.status(500).body(error);
    }
}

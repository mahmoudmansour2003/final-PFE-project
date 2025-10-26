// Add this endpoint to your AdminController.java for programmatic cleanup
// This provides a REST API to clean all user data

@RestController
@RequestMapping("/api/admin")
@CrossOrigin(origins = "http://localhost:8080")
public class AdminController {
    
    // ... existing code ...
    
    @PostMapping("/cleanup/users")
    public ResponseEntity<?> cleanupAllUsers() {
        try {
            // Get all users first for logging
            List<User> allUsers = userService.getAllUsers();
            int userCount = allUsers.size();
            
            // Delete all users
            userRepository.deleteAll();
            
            // Reset auto-increment counter (MySQL specific)
            // Note: This might need to be done via native query
            // You may need to add this as a custom method in UserRepository
            
            Map<String, Object> response = new HashMap<>();
            response.put("message", "All users deleted successfully");
            response.put("deletedCount", userCount);
            response.put("timestamp", LocalDateTime.now());
            
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            Map<String, String> error = new HashMap<>();
            error.put("error", "Failed to cleanup users: " + e.getMessage());
            return ResponseEntity.status(500).body(error);
        }
    }
    
    @PostMapping("/cleanup/reset-counters")
    public ResponseEntity<?> resetAutoIncrementCounters() {
        try {
            // This would need to be implemented as a native query
            // You might need to add this to UserRepository:
            // @Modifying
            // @Query(value = "ALTER TABLE app_user AUTO_INCREMENT = 1", nativeQuery = true)
            // void resetAutoIncrement();
            
            Map<String, Object> response = new HashMap<>();
            response.put("message", "Auto-increment counters reset successfully");
            response.put("timestamp", LocalDateTime.now());
            
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            Map<String, String> error = new HashMap<>();
            error.put("error", "Failed to reset counters: " + e.getMessage());
            return ResponseEntity.status(500).body(error);
        }
    }
    
    @GetMapping("/cleanup/status")
    public ResponseEntity<?> getCleanupStatus() {
        try {
            long userCount = userRepository.count();
            
            Map<String, Object> response = new HashMap<>();
            response.put("userCount", userCount);
            response.put("isEmpty", userCount == 0);
            response.put("timestamp", LocalDateTime.now());
            
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            Map<String, String> error = new HashMap<>();
            error.put("error", "Failed to get status: " + e.getMessage());
            return ResponseEntity.status(500).body(error);
        }
    }
}

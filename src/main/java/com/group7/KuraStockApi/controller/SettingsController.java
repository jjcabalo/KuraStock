package com.group7.KuraStockApi.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.group7.KuraStockApi.model.User;
import com.group7.KuraStockApi.repository.UserRepository;
import com.group7.KuraStockApi.service.UserService;

@RestController
@RequestMapping("/api/settings")
public class SettingsController {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private UserService userService;

    private static final Long SINGLE_USER_ID = 1L;

    // Get user info
    @GetMapping
    public User getUser() {
        return userRepository.findById(SINGLE_USER_ID).orElse(null);
    }

    // Update profile (name + email)
    @PutMapping("/profile")
    public User updateProfile(@RequestBody User updatedUser) {
        return userRepository.findById(SINGLE_USER_ID).map(user -> {
            user.setName(updatedUser.getName());
            user.setEmail(updatedUser.getEmail());
            return userRepository.save(user);
        }).orElse(null);
    }

    // Change password
    @PutMapping("/password")
    public String changePassword(@RequestBody PasswordChangeRequest request) {
        User user = userRepository.findById(SINGLE_USER_ID).orElse(null);
        if (user == null) return "User not found";

        if (!userService.verifyCredentials(user.getEmail(), request.getCurrentPassword())) {
            return "Current password is incorrect";
        }

        userService.changePassword(user.getEmail(), request.getNewPassword());
        return "Password updated successfully";
    }

    // DTO for password change
    public static class PasswordChangeRequest {
        private String currentPassword;
        private String newPassword;

        public String getCurrentPassword() { return currentPassword; }
        public void setCurrentPassword(String currentPassword) { this.currentPassword = currentPassword; }
        public String getNewPassword() { return newPassword; }
        public void setNewPassword(String newPassword) { this.newPassword = newPassword; }
    }
}

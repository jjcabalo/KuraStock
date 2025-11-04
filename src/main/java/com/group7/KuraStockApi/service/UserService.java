package com.group7.KuraStockApi.service;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;
import java.util.Random;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.group7.KuraStockApi.model.User;
import com.group7.KuraStockApi.repository.UserRepository;

@Service
public class UserService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private JavaMailSender mailSender;

    private BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    // 🔹 OTP LOGIN METHODS
    public boolean verifyCredentials(String email, String password) {
        User user = userRepository.findByEmail(email);
        return user != null && passwordEncoder.matches(password, user.getPassword());
    }

    public void generateAndSendOtp(User user) {
        String otp = String.valueOf(100000 + new Random().nextInt(900000));
        user.setOtp(otp);
        user.setOtpGeneratedAt(LocalDateTime.now());
        userRepository.save(user);

        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(user.getEmail());
        message.setSubject("KuraStock Login Verification");
        message.setText("Your OTP code is: " + otp + "\nThis code expires in 5 minutes.");
        mailSender.send(message);
    }

    public boolean verifyOtp(String email, String otp) {
        User user = userRepository.findByEmail(email);
        if (user == null) return false;
        if (user.getOtp() == null || !user.getOtp().equals(otp)) return false;
        return user.getOtpGeneratedAt().isAfter(LocalDateTime.now().minusMinutes(5));
    }

    public void changePassword(String email, String newPassword) {
        User user = userRepository.findByEmail(email);
        user.setPassword(passwordEncoder.encode(newPassword));
        userRepository.save(user);
    }

    // 🔹 PASSWORD RESET METHODS
    private final Map<String, PasswordResetToken> resetTokens = new HashMap<>();

    private static class PasswordResetToken {
        String email;
        LocalDateTime expiresAt;

        PasswordResetToken(String email, LocalDateTime expiresAt) {
            this.email = email;
            this.expiresAt = expiresAt;
        }
    }

    public String generatePasswordResetToken(User user) {
        String token = UUID.randomUUID().toString();
        resetTokens.put(token, new PasswordResetToken(user.getEmail(), LocalDateTime.now().plusMinutes(15)));
        return token;
    }

    public void sendPasswordResetEmail(User user, String resetLink) {
        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(user.getEmail());
        message.setSubject("KuraStock Password Reset");
        message.setText("Click the link below to reset your password:\n\n" + resetLink +
                        "\n\nThis link expires in 15 minutes.");
        mailSender.send(message);
    }

    public boolean validatePasswordResetToken(String token) {
        PasswordResetToken prt = resetTokens.get(token);
        return prt != null && prt.expiresAt.isAfter(LocalDateTime.now());
    }

    public boolean resetPassword(String token, String newPassword) {
        PasswordResetToken prt = resetTokens.get(token);
        if (prt == null || prt.expiresAt.isBefore(LocalDateTime.now())) return false;

        User user = userRepository.findByEmail(prt.email);
        if (user == null) return false;

        user.setPassword(passwordEncoder.encode(newPassword));
        userRepository.save(user);
        resetTokens.remove(token);
        return true;
    }
}
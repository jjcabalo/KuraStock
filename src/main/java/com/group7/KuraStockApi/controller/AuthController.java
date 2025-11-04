package com.group7.KuraStockApi.controller;

import java.util.Optional;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.group7.KuraStockApi.model.User;
import com.group7.KuraStockApi.repository.UserRepository;
import com.group7.KuraStockApi.service.UserService;

@Controller
public class AuthController {

    @Autowired
    private UserService userService;

    @Autowired
    private UserRepository userRepository;

    @PostMapping("/signin")
    public String signin(@RequestParam String email, @RequestParam String password, HttpSession session, Model model) {
        if (userService.verifyCredentials(email, password)) {
            User user = userRepository.findByEmail(email);
            userService.generateAndSendOtp(user);
            session.setAttribute("email", email);
            return "verify_signin";
        } else {
            model.addAttribute("error", "Invalid credentials");
            return "signin";
        }
    }

    @PostMapping("/verify")
    public String verifyOtp(@RequestParam String otp, HttpSession session, Model model) {
        String email = (String) session.getAttribute("email");
        User user = userRepository.findByEmail(email);

        if (user != null && userService.verifyOtp(email, otp)) {
            org.springframework.security.authentication.UsernamePasswordAuthenticationToken authToken =
                new org.springframework.security.authentication.UsernamePasswordAuthenticationToken(
                    user.getEmail(),
                    null,
                    java.util.Collections.singletonList(
                        new org.springframework.security.core.authority.SimpleGrantedAuthority("ROLE_" + user.getRole().toUpperCase())
                    )
                );

            org.springframework.security.core.context.SecurityContextHolder.getContext().setAuthentication(authToken);
            session.setAttribute("authenticated", true);

            return "redirect:/dashboard";
        } else {
            model.addAttribute("error", "Invalid or expired OTP");
            return "verify_signin";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/signin";
    }

    @GetMapping("/forgot_pw")
    public String sendForgotPwLink(Model model) {
        // single-user setup: fetch admin user with id=1
        Optional<User> optionalUser = userRepository.findById(1L);
        if (!optionalUser.isPresent()) {
            model.addAttribute("error", "Admin account not found.");
            return "signin";
        }
        User user = optionalUser.get();

        // generate token and send email
        String token = userService.generatePasswordResetToken(user);
        String resetLink = "http://localhost:18081/change_pw?token=" + token; // use your port
        userService.sendPasswordResetEmail(user, resetLink);

        model.addAttribute("success", "Password reset link sent successfully.");
        return "forgot_pw";
    }

    @PostMapping("/forgot_pw")
    public String processForgotPw(@RequestParam String email, Model model) {
        User user = userRepository.findByEmail(email);
        if (user == null) {
            model.addAttribute("error", "Email not found");
            return "forgot_pw";
        }

        // Generate reset token
        String token = userService.generatePasswordResetToken(user);
        String resetLink = "http://localhost:18081/change_pw?token=" + token;

        // Send reset email
        userService.sendPasswordResetEmail(user, resetLink);

        model.addAttribute("success", "Password reset link sent successfully! Please check your email.");
        return "forgot_pw";
    }

    @GetMapping("/change_pw")
    public String showChangePwPage(@RequestParam String token, Model model) {
        if (!userService.validatePasswordResetToken(token)) {
            model.addAttribute("error", "Invalid or expired link");
            return "forgot_pw";
        }
        model.addAttribute("token", token);
        return "change_pw";
    }

    @PostMapping("/change_pw")
    public String changePassword(@RequestParam String token, @RequestParam String newPassword, Model model) {
        if (userService.resetPassword(token, newPassword)) {
            model.addAttribute("success", "Password changed successfully. You can now sign in.");
            return "signin";
        } else {
            model.addAttribute("error", "Invalid or expired link");
            return "change_pw";
        }
    }

}
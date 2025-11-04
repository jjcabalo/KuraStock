package com.group7.KuraStockApi.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.LoginUrlAuthenticationEntryPoint;

@Configuration
public class SecurityConfig {

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        http
            .csrf().disable()
            .authorizeRequests()
                // Public pages
                .antMatchers("/", "/signin", "/verify_signin", "/verify",
                             "/forgot_pw", "/change_pw", "/css/**", "/images/**", "/api/**").permitAll()
                // Protected pages
                .antMatchers("/dashboard/**", "/products/**", "/categories/**", "/suppliers/**",
                             "/stocks/**", "/purchase/**", "/sales/**", "/reports/**", "/settings/**").authenticated()
                .anyRequest().authenticated()
            .and()
            .formLogin().disable()
            .exceptionHandling()
                // ✅ Redirect any unauthorized (403/401) access to /signin
                .authenticationEntryPoint(new LoginUrlAuthenticationEntryPoint("/signin"))
            .and()
            .logout()
                .logoutUrl("/logout")
                .logoutSuccessUrl("/signin")
                .invalidateHttpSession(true)      // ✅ Destroy session
                .deleteCookies("JSESSIONID")      // ✅ Clear session cookie
                .permitAll();

        return http.build();
    }
}

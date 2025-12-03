package com.example.project_httm.service;

import com.example.project_httm.model.request.LoginRequest;
import com.example.project_httm.model.request.RegisterRequest;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.userdetails.UserDetailsService;

import java.util.List;

public interface MemberService {

    String getCurrentMember();
    List<String>getCurrentMemberRole();
    ResponseEntity<?> handleLogin(LoginRequest loginRequest);
    ResponseEntity<?> handleRegister(RegisterRequest request);

}

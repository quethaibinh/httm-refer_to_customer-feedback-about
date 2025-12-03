package com.example.project_httm.controller;

import com.example.project_httm.model.request.LoginRequest;
import com.example.project_httm.model.request.RegisterRequest;
import com.example.project_httm.service.MemberService;
import org.eclipse.tags.shaded.org.apache.xpath.operations.Mod;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

@Controller
@RequestMapping("/member")
public class MemberController {

    @Autowired
    private MemberService memberService;

    @GetMapping("/auth")
    public ModelAndView login(){
        ModelAndView mav = new ModelAndView("pages/auth");
        return mav;
    }

    @PostMapping("/login")
    public ResponseEntity<?> handleLogin(@ModelAttribute LoginRequest loginRequest){
        return memberService.handleLogin(loginRequest);
    }

    @PostMapping("/register")
    public ResponseEntity<?> handleRegister(@RequestBody RegisterRequest request){
        return memberService.handleRegister(request);
    }

}

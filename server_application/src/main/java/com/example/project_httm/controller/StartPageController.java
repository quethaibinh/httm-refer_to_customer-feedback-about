package com.example.project_httm.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class StartPageController {

    @GetMapping("/")
    public ModelAndView redirectToLogin() {
        ModelAndView mav = new ModelAndView("pages/auth");
        return mav;
    }

}

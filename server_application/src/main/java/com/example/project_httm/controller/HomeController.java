package com.example.project_httm.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.ModelAndView;

@Controller
@RequestMapping("/member")
public class HomeController {

    @GetMapping("/home")
    public ModelAndView homePage(){
        ModelAndView mav = new ModelAndView("index");
        return mav;
    }

}

package com.example.demo;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Random;


@RestController
public class RandomNumberController
{
    @GetMapping("/number/generate")
    public String hello() {
        return new Random().nextInt(100000) + "";
    }
}
package com.example.project_httm.service;

import org.springframework.http.ResponseEntity;

import java.util.List;

public interface BookService {

    ResponseEntity<?> getAllBook();
    ResponseEntity<?> getBookById(Long id);
    ResponseEntity<?> getBookByName(String name);

}

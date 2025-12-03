package com.example.project_httm.service.impl;

import com.example.project_httm.model.entity.TblBook;
import com.example.project_httm.repository.BookRepo;
import com.example.project_httm.service.BookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class BookServiceImpl implements BookService {

    @Autowired
    private BookRepo bookRepo;

    @Override
    public ResponseEntity<?> getAllBook() {
        try {
            List<TblBook> res = bookRepo.findAll();
            return ResponseEntity.ok(res);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("error BookService: getAllBook(): " + e.getMessage());
        }
    }

    @Override
    public ResponseEntity<?> getBookById(Long id) {
        try{
            TblBook response = bookRepo.findOneById(id);
            return ResponseEntity.ok(response);

        }catch (Exception e){
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("error BookService: getBookById(): " + e.getMessage());
        }
    }

    @Override
    public ResponseEntity<?> getBookByName(String name) {
        try{
            List<TblBook> books = bookRepo.findByNameContainingIgnoreCase(name);
            return ResponseEntity.ok(books);

        }catch (Exception e){
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("error BookService: getBookByName(): " + e.getMessage());
        }
    }
}

package com.example.project_httm.service;

import com.example.project_httm.model.response.ReviewResponse;
import org.springframework.http.ResponseEntity;

import java.util.List;

public interface ReviewService {

    ResponseEntity<?> handleReviewInfor(Long bookId);

}

package com.example.project_httm.repository;

import com.example.project_httm.model.entity.TblReview;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ReviewRepo extends JpaRepository<TblReview, Long> {

    List<TblReview> findAllByBookId(Long bookId);

}

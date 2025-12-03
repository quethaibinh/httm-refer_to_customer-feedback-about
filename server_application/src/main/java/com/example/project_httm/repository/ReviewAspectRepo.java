package com.example.project_httm.repository;


import com.example.project_httm.model.entity.TblReviewAspect;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ReviewAspectRepo extends JpaRepository<TblReviewAspect, Long> {

    List<TblReviewAspect> findAllByBookId(Long bookId);

}

package com.example.project_httm.repository;

import com.example.project_httm.model.entity.TblBook;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface BookRepo extends JpaRepository<TblBook, Long> {

    List<TblBook> findAll();
    TblBook findOneById(Long id);
    List<TblBook> findByNameContainingIgnoreCase(String name);

}

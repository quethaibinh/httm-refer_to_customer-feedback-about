package com.example.project_httm.repository;

import com.example.project_httm.model.entity.TblMember;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface MemberRepo extends JpaRepository<TblMember, Long> {

    TblMember findByEmail(String email);

}

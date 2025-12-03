package com.example.project_httm.model.entity;

import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;

import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "category")
public class TblCategory extends BaseEntity {

    @Column(name = "name", nullable = false)
    private String name;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    @OneToMany(mappedBy = "category", fetch = FetchType.LAZY, cascade = CascadeType.ALL, orphanRemoval = true)
    @JsonManagedReference
    private List<TblBookCategory> bookCategoryList = new ArrayList<>();

    // Constructors
    public TblCategory() {
    }

    public List<TblBookCategory> getBookCategoryList() {
        return bookCategoryList;
    }

    public void setBookCategoryList(List<TblBookCategory> bookCategoryList) {
        this.bookCategoryList = bookCategoryList;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}

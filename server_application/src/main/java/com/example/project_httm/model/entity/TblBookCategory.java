package com.example.project_httm.model.entity;


import com.fasterxml.jackson.annotation.JsonBackReference;
import jakarta.persistence.*;

@Entity
@Table(name = "book_category")
public class TblBookCategory extends BaseEntity {

    @ManyToOne(fetch = FetchType.EAGER, cascade = {CascadeType.PERSIST, CascadeType.MERGE})
    @JoinColumn(name = "book_id")
    @JsonBackReference
    private TblBook book;

    @ManyToOne(fetch = FetchType.EAGER, cascade = {CascadeType.PERSIST, CascadeType.MERGE})
    @JoinColumn(name = "category_id")
    @JsonBackReference
    private TblCategory category;

    public TblBook getBook() {
        return book;
    }

    public void setBook(TblBook book) {
        this.book = book;
    }

    public TblCategory getCategory() {
        return category;
    }

    public void setCategory(TblCategory category) {
        this.category = category;
    }
}

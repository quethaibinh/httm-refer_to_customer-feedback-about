package com.example.project_httm.model.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import jakarta.persistence.*;

@Entity
@Table(name = "book_author")
public class TblBookAuthor extends BaseEntity {

    @ManyToOne(fetch = FetchType.EAGER, cascade = {CascadeType.PERSIST, CascadeType.MERGE})
    @JoinColumn(name = "book_id")
    @JsonBackReference
    private TblBook book;

    @ManyToOne(fetch = FetchType.EAGER, cascade = {CascadeType.PERSIST, CascadeType.MERGE})
    @JoinColumn(name = "author_id")
    @JsonBackReference
    private TblAuthor author;

    public TblBook getBook() {
        return book;
    }

    public void setBook(TblBook book) {
        this.book = book;
    }

    public TblAuthor getAuthor() {
        return author;
    }

    public void setAuthor(TblAuthor author) {
        this.author = author;
    }
}

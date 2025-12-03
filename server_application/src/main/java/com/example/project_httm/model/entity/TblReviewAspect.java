package com.example.project_httm.model.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.mysql.cj.x.protobuf.MysqlxCursor;
import jakarta.persistence.*;

@Entity
@Table(name = "review_aspect")
public class TblReviewAspect extends BaseEntity {

    @Column(name = "aspect_code")
    private String aspectCode;

    @Column(name = "sentiment")
    private String sentiment;

    @ManyToOne(fetch = FetchType.LAZY, cascade = {CascadeType.PERSIST, CascadeType.MERGE})
    @JoinColumn(name = "review_id")
    @JsonBackReference
    private TblReview review;

    @ManyToOne(fetch = FetchType.LAZY, cascade = {CascadeType.PERSIST, CascadeType.MERGE})
    @JoinColumn(name = "book_id")
    @JsonBackReference
    private TblBook book;

    public String getAspectCode() {
        return aspectCode;
    }

    public void setAspectCode(String aspectCode) {
        this.aspectCode = aspectCode;
    }

    public String getSentiment() {
        return sentiment;
    }

    public void setSentiment(String sentiment) {
        this.sentiment = sentiment;
    }

    public TblReview getReview() {
        return review;
    }

    public void setReview(TblReview review) {
        this.review = review;
    }

    public TblBook getBook() {
        return book;
    }

    public void setBook(TblBook book) {
        this.book = book;
    }
}

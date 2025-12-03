package com.example.project_httm.model.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;

import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "review")
public class TblReview extends BaseEntity {

    @Column(name = "raw_text", columnDefinition = "TEXT")
    private String rawText;

    @Column(name = "rating")
    private float rating;

    @Column(name = "source")
    private String soucre;

    @Column(name = "status")
    private Boolean status;

    @Column(name = "sentiment")
    private String sentiment;

    @ManyToOne(fetch = FetchType.LAZY, cascade = {CascadeType.PERSIST, CascadeType.MERGE})
    @JoinColumn(name = "book_id")
    @JsonBackReference
    private TblBook book;

    @OneToMany(mappedBy = "review", fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    @JsonManagedReference
    private List<TblReviewAspect> reviewAspectList = new ArrayList<>();

    public String getRawText() {
        return rawText;
    }

    public void setRawText(String rawText) {
        this.rawText = rawText;
    }

    public float getRating() {
        return rating;
    }

    public void setRating(float rating) {
        this.rating = rating;
    }

    public String getSoucre() {
        return soucre;
    }

    public void setSoucre(String soucre) {
        this.soucre = soucre;
    }

    public Boolean getStatus() {
        return status;
    }

    public void setStatus(Boolean status) {
        this.status = status;
    }

    public String getSentiment() {
        return sentiment;
    }

    public void setSentiment(String sentiment) {
        this.sentiment = sentiment;
    }

    public TblBook getBook() {
        return book;
    }

    public void setBook(TblBook book) {
        this.book = book;
    }

    public List<TblReviewAspect> getReviewAspectList() {
        return reviewAspectList;
    }

    public void setReviewAspectList(List<TblReviewAspect> reviewAspectList) {
        this.reviewAspectList = reviewAspectList;
    }
}

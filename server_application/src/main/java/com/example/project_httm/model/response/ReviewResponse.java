package com.example.project_httm.model.response;

import com.example.project_httm.model.entity.TblReview;
import com.example.project_httm.model.entity.TblReviewAspect;

import java.time.LocalDate;
import java.util.List;

public class ReviewResponse {

    private Long bookId;
    private List<TblReview> reviews;
    private PercentResponse sentimentOverall;
    private List<PercentResponse> sentimentAspects;

    public ReviewResponse() {
    }

    public ReviewResponse(Long bookId, List<TblReview> reviews, List<TblReviewAspect> reviewAspects, PercentResponse sentimentOverall, List<PercentResponse> sentimentAspects) {
        this.bookId = bookId;
        this.reviews = reviews;
        this.sentimentOverall = sentimentOverall;
        this.sentimentAspects = sentimentAspects;
    }

    public Long getBookId() {
        return bookId;
    }

    public void setBookId(Long bookId) {
        this.bookId = bookId;
    }

    public List<TblReview> getReviews() {
        return reviews;
    }

    public void setReviews(List<TblReview> reviews) {
        this.reviews = reviews;
    }

    public PercentResponse getSentimentOverall() {
        return sentimentOverall;
    }

    public void setSentimentOverall(PercentResponse sentimentOverall) {
        this.sentimentOverall = sentimentOverall;
    }

    public List<PercentResponse> getSentimentAspects() {
        return sentimentAspects;
    }

    public void setSentimentAspects(List<PercentResponse> sentimentAspects) {
        this.sentimentAspects = sentimentAspects;
    }
}

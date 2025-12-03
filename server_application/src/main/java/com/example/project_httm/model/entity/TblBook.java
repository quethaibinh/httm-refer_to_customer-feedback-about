package com.example.project_httm.model.entity;

import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;

@Entity
@Table(name = "books")
public class TblBook extends BaseEntity {

    @Column(name = "name", nullable = false)
    private String name;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    @Column(name = "brand")
    private String brand;

    @Column(name = "thumbnail")
    private String thumbnail;

    @Column(name = "number_of_page")
    private Long numberOfPage;

    @Column(name = "language")
    private String language;

    @Column(name = "is_active")
    private Boolean isActive = true;

    @OneToMany(mappedBy = "book", fetch = FetchType.LAZY, cascade = CascadeType.ALL, orphanRemoval = true)
    @JsonManagedReference // Chỉ serialize danh sách này
    private List<TblBookAuthor> bookAuthors = new ArrayList<>();

    @OneToMany(mappedBy = "book", fetch = FetchType.LAZY, cascade = CascadeType.ALL, orphanRemoval = true)
    @JsonManagedReference // Chỉ serialize danh sách này
    private List<TblBookCategory> bookCategories = new ArrayList<>();

    @OneToMany(mappedBy = "book", fetch = FetchType.LAZY, cascade = CascadeType.DETACH, orphanRemoval = true)
    @JsonManagedReference
    private List<TblReview> reviews = new ArrayList<>();

    @OneToMany(mappedBy = "book", fetch = FetchType.LAZY, cascade = CascadeType.DETACH, orphanRemoval = true)
    @JsonManagedReference
    private List<TblReviewAspect> reviewAspects = new ArrayList<>();

    // Constructors
    public TblBook() {
    }

    public List<TblBookAuthor> getBookAuthors() {
        return bookAuthors;
    }

    public void setBookAuthors(List<TblBookAuthor> bookAuthors) {
        this.bookAuthors = bookAuthors;
    }

    public List<TblBookCategory> getBookCategories() {
        return bookCategories;
    }

    public void setBookCategories(List<TblBookCategory> bookCategories) {
        this.bookCategories = bookCategories;
    }

    public String getBrand() {
        return brand;
    }

    public void setBrand(String brand) {
        this.brand = brand;
    }

    public Boolean getActive() {
        return isActive;
    }

    public void setActive(Boolean active) {
        isActive = active;
    }

    // Getters and Setters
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

    public String getThumbnail() {
        return thumbnail;
    }

    public void setThumbnail(String thumbnail) {
        this.thumbnail = thumbnail;
    }

    public Long getNumberOfPage() {
        return numberOfPage;
    }

    public void setNumberOfPage(Long numberOfPage) {
        this.numberOfPage = numberOfPage;
    }

    public String getLanguage() {
        return language;
    }

    public void setLanguage(String language) {
        this.language = language;
    }

    public Boolean getIsActive() {
        return isActive;
    }

    public void setIsActive(Boolean isActive) {
        this.isActive = isActive;
    }

//    public List<TblBookAuthor> getBookAuthors() {
//        return bookAuthors;
//    }
//
//    public void setBookAuthors(List<TblBookAuthor> bookAuthors) {
//        this.bookAuthors = bookAuthors;
//    }
//
//    public List<TblBookCategory> getBookCategories() {
//        return bookCategories;
//    }
//
//    public void setBookCategories(List<TblBookCategory> bookCategories) {
//        this.bookCategories = bookCategories;
//    }

    public List<TblReview> getReviews() {
        return reviews;
    }

    public void setReviews(List<TblReview> reivews) {
        this.reviews = reivews;
    }

    public List<TblReviewAspect> getReviewAspects() {
        return reviewAspects;
    }

    public void setReviewAspects(List<TblReviewAspect> reviewAspects) {
        this.reviewAspects = reviewAspects;
    }
}

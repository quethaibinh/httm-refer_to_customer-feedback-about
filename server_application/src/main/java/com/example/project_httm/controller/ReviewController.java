package com.example.project_httm.controller;

import com.example.project_httm.model.entity.TblBook;
import com.example.project_httm.model.entity.TblReview;
import com.example.project_httm.model.response.ReviewResponse;
import com.example.project_httm.service.BookService;
import com.example.project_httm.service.ReviewService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import java.util.List;

@Controller
@RequestMapping("/member")
public class ReviewController {

    @Autowired
    private BookService bookService;

    @Autowired
    private ReviewService reviewService;

    @GetMapping("/review/{bookId}")
    public ModelAndView getReviewInfor(
            @PathVariable Long bookId,
            @org.springframework.web.bind.annotation.RequestParam(defaultValue = "1") int page,
            @org.springframework.web.bind.annotation.RequestParam(defaultValue = "3") int size) {

        ModelAndView mav = new ModelAndView("pages/Review");

        ResponseEntity<?> bookResponse = bookService.getBookById(bookId);
        TblBook bookDetail = (TblBook) bookResponse.getBody();
        mav.addObject("book", bookDetail);

        // lấy thông tin review của cuốn sách
        ResponseEntity<?> reviewResponse = reviewService.handleReviewInfor(bookId);
        ReviewResponse reviewRes = (ReviewResponse) reviewResponse.getBody();
        List<TblReview> reviews = reviewRes.getReviews();

        // Tính toán phân trang
        int totalReviews = (reviews != null) ? reviews.size() : 0;
        int totalPages = (totalReviews > 0) ? (int) Math.ceil((double) totalReviews / size) : 1;

        // Đảm bảo page không vượt quá totalPages
        int currentPageValid = Math.min(Math.max(1, page), totalPages);

        // Lấy reviews cho trang hiện tại
        List<TblReview> paginatedReviews;
        if (reviews != null && !reviews.isEmpty()) {
            int startIndex = (currentPageValid - 1) * size;
            int endIndex = Math.min(startIndex + size, totalReviews);

            // Đảm bảo startIndex không vượt quá size của list
            if (startIndex < totalReviews) {
                paginatedReviews = reviews.subList(startIndex, endIndex);
            } else {
                paginatedReviews = reviews; // Trả về empty list
            }
        } else {
            paginatedReviews = reviews;
        }

        mav.addObject("reviews", paginatedReviews);
        mav.addObject("currentPage", currentPageValid);
        mav.addObject("totalPages", totalPages);
        mav.addObject("totalItems", totalReviews);
        mav.addObject("pageSize", size);
        mav.addObject("sentimentOverall", reviewRes.getSentimentOverall());
        mav.addObject("sentimentAspect", reviewRes.getSentimentAspects());

//        System.out.println("Total reviews: " + totalReviews);
//        System.out.println("Page size: " + size);
//        System.out.println("Total pages: " + totalPages);
//        System.out.println("Current page: " + currentPageValid);
//        System.out.println("Reviews in current page: " + (paginatedReviews != null ? paginatedReviews.size() : 0));

        return mav;
    }

}

package com.example.project_httm.controller;

import com.example.project_httm.model.entity.TblBook;
import com.example.project_httm.model.response.ReviewResponse;
import com.example.project_httm.service.BookService;
import com.example.project_httm.service.ReviewService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/member")
public class CompareController {

    @Autowired
    private BookService bookService;

    @Autowired
    private ReviewService reviewService;

    private static final String COMPARE_LIST_KEY = "compareList";
    private static final int MAX_COMPARE_ITEMS = 4;

    @GetMapping("/compare")
    public ModelAndView showComparePage(HttpSession session) {
        ModelAndView mav = new ModelAndView("pages/Compare");

        // Lấy danh sách sách đang so sánh từ session
        List<Long> compareList = (List<Long>) session.getAttribute(COMPARE_LIST_KEY);

        if (compareList == null || compareList.isEmpty()) {
            mav.addObject("books", new ArrayList<>());
            mav.addObject("booksData", new ArrayList<>());
            return mav;
        }

        // Lấy thông tin chi tiết của các sách
        List<TblBook> books = new ArrayList<>();
        List<Map<String, Object>> booksData = new ArrayList<>();

        for (Long bookId : compareList) {
            ResponseEntity<?> response = bookService.getBookById(bookId);
            if (response.getStatusCode().is2xxSuccessful()) {
                TblBook book = (TblBook) response.getBody();
                books.add(book);

                // Lấy thông tin review để tính rating trung bình
                Map<String, Object> bookData = new HashMap<>();
                bookData.put("book", book);

                try {
                    ResponseEntity<?> reviewResponse = reviewService.handleReviewInfor(bookId);
                    if (reviewResponse.getStatusCode().is2xxSuccessful()) {
                        ReviewResponse reviewRes = (ReviewResponse) reviewResponse.getBody();

                        // Tính rating trung bình
                        double avgRating = 0.0;
                        int totalReviews = reviewRes.getReviews() != null ? reviewRes.getReviews().size() : 0;

                        if (totalReviews > 0 && reviewRes.getReviews() != null) {
                            double sum = reviewRes.getReviews().stream()
                                    .mapToDouble(r -> {
                                        return r.getRating();
                                    })
                                    .sum();
                            avgRating = sum / totalReviews;
                        }

                        bookData.put("avgRating", avgRating);
                        bookData.put("totalReviews", totalReviews);
                        bookData.put("sentimentOverall", reviewRes.getSentimentOverall());
                    } else {
                        bookData.put("avgRating", 0.0);
                        bookData.put("totalReviews", 0);
                        bookData.put("sentimentOverall", null);
                    }
                } catch (Exception e) {
                    bookData.put("avgRating", 0.0);
                    bookData.put("totalReviews", 0);
                    bookData.put("sentimentOverall", null);
                }

                booksData.add(bookData);
            }
        }

        mav.addObject("books", books);
        mav.addObject("booksData", booksData);
        mav.addObject("compareCount", books.size());
        mav.addObject("maxCompare", MAX_COMPARE_ITEMS);

        return mav;
    }

    @PostMapping("/compare/add/{bookId}")
    @ResponseBody
    public Map<String, Object> addToCompare(@PathVariable Long bookId, HttpSession session) {
        Map<String, Object> response = new HashMap<>();

        List<Long> compareList = (List<Long>) session.getAttribute(COMPARE_LIST_KEY);
        if (compareList == null) {
            compareList = new ArrayList<>();
        }

        // Kiểm tra đã đạt giới hạn chưa
        if (compareList.size() >= MAX_COMPARE_ITEMS) {
            response.put("success", false);
            response.put("message", "Bạn chỉ có thể so sánh tối đa " + MAX_COMPARE_ITEMS + " cuốn sách cùng lúc!");
            return response;
        }

        // Kiểm tra sách đã có trong danh sách chưa
        if (compareList.contains(bookId)) {
            response.put("success", false);
            response.put("message", "Cuốn sách này đã có trong danh sách so sánh!");
            return response;
        }

        // Thêm vào danh sách
        compareList.add(bookId);
        session.setAttribute(COMPARE_LIST_KEY, compareList);

        response.put("success", true);
        response.put("message", "Đã thêm vào danh sách so sánh!");
        response.put("compareCount", compareList.size());

        return response;
    }

    @PostMapping("/compare/remove/{bookId}")
    @ResponseBody
    public Map<String, Object> removeFromCompare(@PathVariable Long bookId, HttpSession session) {
        Map<String, Object> response = new HashMap<>();

        List<Long> compareList = (List<Long>) session.getAttribute(COMPARE_LIST_KEY);
        if (compareList != null) {
            compareList.remove(bookId);
            session.setAttribute(COMPARE_LIST_KEY, compareList);
        }

        response.put("success", true);
        response.put("message", "Đã xóa khỏi danh sách so sánh!");
        response.put("compareCount", compareList != null ? compareList.size() : 0);

        return response;
    }

    @PostMapping("/compare/clear")
    @ResponseBody
    public Map<String, Object> clearCompare(HttpSession session) {
        Map<String, Object> response = new HashMap<>();

        session.removeAttribute(COMPARE_LIST_KEY);

        response.put("success", true);
        response.put("message", "Đã xóa tất cả sách khỏi danh sách so sánh!");

        return response;
    }

    @GetMapping("/compare/count")
    @ResponseBody
    public Map<String, Object> getCompareCount(HttpSession session) {
        Map<String, Object> response = new HashMap<>();

        List<Long> compareList = (List<Long>) session.getAttribute(COMPARE_LIST_KEY);
        int count = compareList != null ? compareList.size() : 0;

        response.put("count", count);
        response.put("bookIds", compareList != null ? compareList : new ArrayList<>());

        return response;
    }
}

package com.example.project_httm.controller;

import com.example.project_httm.model.entity.TblBook;
import com.example.project_httm.service.BookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import java.util.List;

@Controller
@RequestMapping("/member")
public class BookController {

    @Autowired
    private BookService bookService;

    @GetMapping("/books")
    public ModelAndView getAllbook(
            @RequestParam(name = "page", defaultValue = "1") int page,
            @RequestParam(name = "size", defaultValue = "6") int size) {
        ModelAndView mav = new ModelAndView("pages/Books");

        // Lấy danh sách tất cả các sách
        ResponseEntity<?> response = bookService.getAllBook();
        if (response.getStatusCode().is2xxSuccessful()) {
            List<TblBook> allBooks = (List<TblBook>) response.getBody();

            if (allBooks != null && !allBooks.isEmpty()) {
                // Tính toán phân trang
                int totalBooks = allBooks.size();
                int totalPages = (int) Math.ceil((double) totalBooks / size);

                // Đảm bảo page hợp lệ
                if (page < 1)
                    page = 1;
                if (page > totalPages)
                    page = totalPages;

                // Lấy sách cho trang hiện tại
                int startIndex = (page - 1) * size;
                int endIndex = Math.min(startIndex + size, totalBooks);
                List<TblBook> booksForPage = allBooks.subList(startIndex, endIndex);

                mav.addObject("books", booksForPage);
                mav.addObject("totalBooks", totalBooks);
                mav.addObject("currentPage", page);
                mav.addObject("pageSize", size);
                mav.addObject("totalPages", totalPages);
            } else {
                mav.addObject("books", allBooks);
                mav.addObject("totalBooks", 0);
                mav.addObject("currentPage", 1);
                mav.addObject("pageSize", size);
                mav.addObject("totalPages", 1);
            }
        }

        return mav;
    }

    @GetMapping("/book/{id}")
    public ModelAndView getBookById(@PathVariable("id") Long id) {
        ModelAndView mav = new ModelAndView("pages/BookDetail");

        ResponseEntity<?> response = bookService.getBookById(id);
        if (!response.getStatusCode().is2xxSuccessful()) {
            // Nếu không tìm thấy sách, chuyển về trang danh sách
            mav.setViewName("redirect:/member/books");

        }
        TblBook bookDetail = (TblBook) response.getBody();
        mav.addObject("book", bookDetail);

        return mav;
    }

    @GetMapping("/books/search")
    public ModelAndView searchBooks(
            @RequestParam(name = "keyword", required = false) String keyword,
            @RequestParam(name = "page", defaultValue = "1") int page,
            @RequestParam(name = "size", defaultValue = "6") int size) {
        ModelAndView mav = new ModelAndView("pages/Books");

        List<TblBook> allBooks = null;

        // Nếu keyword rỗng hoặc null, hiển thị tất cả sách
        if (keyword == null || keyword.trim().isEmpty()) {
            ResponseEntity<?> response = bookService.getAllBook();
            if (response.getStatusCode().is2xxSuccessful()) {
                allBooks = (List<TblBook>) response.getBody();
                mav.addObject("searchKeyword", "");
            }
        } else {
            // Tìm kiếm sách theo tên
            ResponseEntity<?> response = bookService.getBookByName(keyword.trim());
            if (response.getStatusCode().is2xxSuccessful()) {
                allBooks = (List<TblBook>) response.getBody();
                mav.addObject("searchKeyword", keyword.trim());

                // Log để debug
                System.out.println("Search keyword: " + keyword);
                System.out.println("Found books: " + (allBooks != null ? allBooks.size() : 0));
            }
        }

        // Áp dụng phân trang
        if (allBooks != null && !allBooks.isEmpty()) {
            int totalBooks = allBooks.size();
            int totalPages = (int) Math.ceil((double) totalBooks / size);

            // Đảm bảo page hợp lệ
            if (page < 1)
                page = 1;
            if (page > totalPages)
                page = totalPages;

            // Lấy sách cho trang hiện tại
            int startIndex = (page - 1) * size;
            int endIndex = Math.min(startIndex + size, totalBooks);
            List<TblBook> booksForPage = allBooks.subList(startIndex, endIndex);

            mav.addObject("books", booksForPage);
            mav.addObject("totalBooks", totalBooks);
            mav.addObject("currentPage", page);
            mav.addObject("pageSize", size);
            mav.addObject("totalPages", totalPages);
        } else {
            mav.addObject("books", allBooks);
            mav.addObject("totalBooks", 0);
            mav.addObject("currentPage", 1);
            mav.addObject("pageSize", size);
            mav.addObject("totalPages", 1);
        }

        return mav;
    }

//    @GetMapping("/book/compare")
//    public ModelAndView compareBook() {
//        ModelAndView mav = new ModelAndView("pages/Compare");
//
//        return mav;
//    }

}

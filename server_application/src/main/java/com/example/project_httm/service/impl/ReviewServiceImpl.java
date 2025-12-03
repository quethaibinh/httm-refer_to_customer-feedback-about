package com.example.project_httm.service.impl;

import com.example.project_httm.model.entity.TblReview;
import com.example.project_httm.model.entity.TblReviewAspect;
import com.example.project_httm.model.response.PercentResponse;
import com.example.project_httm.model.response.ReviewResponse;
import com.example.project_httm.repository.ReviewAspectRepo;
import com.example.project_httm.repository.ReviewRepo;
import com.example.project_httm.service.ReviewService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class ReviewServiceImpl implements ReviewService {

    @Autowired
    private ReviewRepo reviewRepo;

    @Autowired
    private ReviewAspectRepo reviewAspectRepo;

    @Override
    public ResponseEntity<?> handleReviewInfor(Long bookId) {
        try{
            List<TblReview> reviews = reviewRepo.findAllByBookId(bookId);
            List<TblReviewAspect> reviewAspects = reviewAspectRepo.findAllByBookId(bookId);
            ReviewResponse reviewResponse = new ReviewResponse();
            reviewResponse.setReviews(reviews);
            reviewResponse.setBookId(bookId);

            // tính toán các tỷ lệ
            int totalReviews = reviews.size();
            int positive = 0;
            int netrual = 0;
            int negative = 0;
            for (TblReview review : reviews) {
                if (review.getSentiment().equals("LABEL_2"))
                    positive += 1;
                else if (review.getSentiment().equals("LABEL_1"))
                    netrual += 1;
                else
                    negative += 1;
            }
            if (totalReviews != 0) {
                reviewResponse.setSentimentOverall(new PercentResponse("sentiment_overall", (float) (positive * 1.0 / totalReviews),
                        (float) (netrual * 1.0 / totalReviews), (float) (negative * 1.0 / totalReviews)));
            } else {
                reviewResponse.setSentimentOverall(new PercentResponse("sentiment__overall", 0, 0, 0));
            }
            int ndPositive = 0, ndNetrual = 0, ndNegative = 0;
            int htPositive = 0, htNetrual = 0, htNegative = 0;
            int gcPositive = 0, gcNetrual = 0, gcNegative = 0;
            int ghPositive = 0, ghNetrual = 0, ghNegative = 0;
            int dvPositive = 0, dvNetrual = 0, dvNegative = 0;

            // Đếm sentiment cho từng aspect
            for (TblReviewAspect reviewAspect : reviewAspects) {
                String aspectCode = reviewAspect.getAspectCode();
                String sentiment = reviewAspect.getSentiment();

                if (aspectCode.equals("noi_dung")) {
                    if (sentiment.equals("LABEL_2"))  ndPositive += 1;
                    else if (sentiment.equals("LABEL_1")) ndNetrual += 1;
                    else ndNegative += 1;
                } else if (aspectCode.equals("hinh_thuc")) {
                    if (sentiment.equals("LABEL_2")) htPositive += 1;
                    else if (sentiment.equals("LABEL_1")) htNetrual += 1;
                    else htNegative += 1;
                } else if (aspectCode.equals("gia_ca")) {
                    if (sentiment.equals("LABEL_2")) gcPositive += 1;
                    else if (sentiment.equals("LABEL_1")) gcNetrual += 1;
                    else gcNegative += 1;
                } else if (aspectCode.equals("giao_hang")) {
                    if (sentiment.equals("LABEL_2")) ghPositive += 1;
                    else if (sentiment.equals("LABEL_1")) ghNetrual += 1;
                    else ghNegative += 1;
                } else if (aspectCode.equals("dich_vu")) {
                    if (sentiment.equals("LABEL_2")) dvPositive += 1;
                    else if (sentiment.equals("LABEL_1")) dvNetrual += 1;
                    else dvNegative += 1;
                }
            }

            // Tính tổng số review aspect cho mỗi loại
            int ndTotal = ndPositive + ndNetrual + ndNegative;
            int htTotal = htPositive + htNetrual + htNegative;
            int gcTotal = gcPositive + gcNetrual + gcNegative;
            int ghTotal = ghPositive + ghNetrual + ghNegative;
            int dvTotal = dvPositive + dvNetrual + dvNegative;

            // Thêm các PercentResponse cho từng aspect vào model
            List<PercentResponse> listAspectPercent = new ArrayList<>();
            if (ndTotal > 0) {
                listAspectPercent.add(new PercentResponse("noi_dung",
                        (float) (ndPositive * 1.0 / ndTotal),
                        (float) (ndNetrual * 1.0 / ndTotal),
                        (float) (ndNegative * 1.0 / ndTotal)));
            }else {listAspectPercent.add(new PercentResponse("noi_dung", 0, 0, 0));}

            if (htTotal > 0) {
                listAspectPercent.add(new PercentResponse("hinh_thuc",
                        (float) (htPositive * 1.0 / htTotal),
                        (float) (htNetrual * 1.0 / htTotal),
                        (float) (htNegative * 1.0 / htTotal)));
            }else {listAspectPercent.add(new PercentResponse("hinh_thuc", 0, 0, 0));}

            if (gcTotal > 0) {
                listAspectPercent.add(new PercentResponse("gia_ca",
                        (float) (gcPositive * 1.0 / gcTotal),
                        (float) (gcNetrual * 1.0 / gcTotal),
                        (float) (gcNegative * 1.0 / gcTotal)));
            }else {listAspectPercent.add(new PercentResponse("gia_ca", 0, 0, 0));}

            if (ghTotal > 0) {
                listAspectPercent.add(new PercentResponse("giao_hang",
                        (float) (ghPositive * 1.0 / ghTotal),
                        (float) (ghNetrual * 1.0 / ghTotal),
                        (float) (ghNegative * 1.0 / ghTotal)));
            }else {listAspectPercent.add(new PercentResponse("giao_hang", 0, 0, 0));}

            if (dvTotal > 0) {
                listAspectPercent.add(new PercentResponse("dich_vu",
                        (float) (dvPositive * 1.0 / dvTotal),
                        (float) (dvNetrual * 1.0 / dvTotal),
                        (float) (dvNegative * 1.0 / dvTotal)));
            }else {listAspectPercent.add(new PercentResponse("dich_vu", 0, 0, 0));}

            reviewResponse.setSentimentAspects(listAspectPercent);

            return ResponseEntity.ok(reviewResponse);


        }catch (Exception e){
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("error ReviewService -> handleReviewInfor(): " + e.getMessage());
        }
    }
}

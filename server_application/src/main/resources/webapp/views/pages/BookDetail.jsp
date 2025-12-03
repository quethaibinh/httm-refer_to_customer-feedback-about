<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết sách - Hệ thống đánh giá và review sách</title>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">

    <link rel="stylesheet" href="<c:url value='/assets/css/product-detail.css'/>">
    <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .description-container {
            position: relative;
            max-width: 100%;
        }

        #bookDescription {
            white-space: pre-line;
            line-height: 1.6;
            transition: all 0.3s ease;
        }

        #bookDescription.collapsed {
            display: -webkit-box;
            -webkit-line-clamp: 5;
            /* Hiển thị 5 dòng */
            -webkit-box-orient: vertical;
            overflow: hidden;
            position: relative;
        }

        #bookDescription.collapsed::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 30px;
            background: linear-gradient(to bottom, rgba(255, 255, 255, 0), rgba(255, 255, 255, 1));
            pointer-events: none;
        }

        #toggleDescriptionBtn {
            color: #007bff !important;
            cursor: pointer;
            font-weight: 500;
            border: none !important;
            background: none !important;
            padding: 5px 0 !important;
            margin-top: 5px;
            display: inline-block;
        }

        #toggleDescriptionBtn:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

    <!-- Header -->
    <c:import url="./layout/header.jsp" />

    <!-- Breadcrumbs -->
    <div class="container">
        <div class="breadcrumb" style="padding: 15px 0;">
            <a href="${pageContext.request.contextPath}/member/home/">Trang chủ</a> >
            <a href="${pageContext.request.contextPath}/member/books">Sách</a> >
            <c:if test="${not empty book.bookCategories}">
                <c:forEach var="category" items="${book.bookCategories}" varStatus="status" end="0">
                    <a href="#">${category.category.name}</a> >
                </c:forEach>
            </c:if>
            <span>${book.name}</span>
        </div>
    </div>

    <!-- Product Detail Section -->
    <section class="product-detail">
        <div class="container">
            <div class="row">
                <!-- Product Gallery -->
                <div class="col-6 col-md-12">
                    <div class="product-gallery">
                        <div class="main-image">
                            <c:choose>
                                <c:when test="${not empty book.thumbnail}">
                                    <img src="${book.thumbnail}" alt="${book.name}">
                                </c:when>
                            </c:choose>
                        </div>
                    </div>

                    <!-- Product Actions -->
                    <div class="card mb-4">
                        <div class="card-body">
                            <div class="d-flex justify-content-between mb-3">
                                <button class="btn btn-outline favorite-btn" data-product="${book.id}">
                                    <i class="far fa-heart"></i> Thêm vào yêu thích
                                </button>
                                <button class="btn btn-outline" onclick="addToCompare('${book.id}', '${book.name}')">
                                    <i class="fas fa-exchange-alt"></i> Thêm vào so sánh
                                </button>
                            </div>
                            <a class="btn btn-primary" style="width: 100%;"
                                href="${pageContext.request.contextPath}/member/review/${book.id}">
                                <i class="fas fa-edit"></i> Xem đánh giá
                            </a>
                        </div>
                    </div>
                </div>

                <!-- Product Info -->
                <div class="col-6 col-md-12">
                    <div class="product-info-detail">
                        <h1>${book.name}</h1>
                        <h2 class="book-author">
                            <c:choose>
                                <c:when test="${not empty book.bookAuthors}">
                                    <c:forEach var="author" items="${book.bookAuthors}" varStatus="status">
                                        ${author.author.name}<c:if test="${!status.last}">, </c:if>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    Chưa có tác giả
                                </c:otherwise>
                            </c:choose>
                        </h2>

                        <div class="product-meta">
                            <div>
                                <span>Thể loại:
                                    <c:choose>
                                        <c:when test="${not empty book.bookCategories}">
                                            <c:forEach var="category" items="${book.bookCategories}" varStatus="status">
                                                <a href="#">${category.category.name}</a>
                                                <c:if test="${!status.last}">, </c:if>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            Chưa phân loại
                                        </c:otherwise>
                                    </c:choose>
                                </span>
                            </div>
                            <c:if test="${not empty book.numberOfPage}">
                                <div>
                                    <span>Số trang: ${book.numberOfPage}</span>
                                </div>
                            </c:if>
                            <c:if test="${not empty book.language}">
                                <div>
                                    <span>Ngôn ngữ: ${book.language}</span>
                                </div>
                            </c:if>
                        </div>

                        <div class="product-description mb-4">
                            <c:choose>
                                <c:when test="${not empty book.description}">
                                    <div class="description-container">
                                        <div id="bookDescription" class="collapsed">
                                            <c:out value="${book.description}" escapeXml="false" />
                                        </div>
                                        <button id="toggleDescriptionBtn" type="button" class="btn btn-link p-0">
                                            Xem thêm
                                        </button>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <p>Chưa có mô tả cho cuốn sách này.</p>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <!-- Back Button -->
                        <div class="mb-4">
                            <a href="${pageContext.request.contextPath}/member/books" class="btn btn-outline">
                                <i class="fas fa-arrow-left"></i> Quay lại danh sách
                            </a>
                        </div>
                    </div>
                </div>
            </div>


        </div>
    </section>

    <!-- Footer -->
    <c:import url="./layout/footer.jsp" />


    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const desc = document.getElementById("bookDescription");
            const btn = document.getElementById("toggleDescriptionBtn");

            if (!desc || !btn) {
                console.log("Không tìm thấy description hoặc button");
                return;
            }

            // Kiểm tra xem có cần nút xem thêm không
            // Dùng line-clamp nên phải kiểm tra scrollHeight vs clientHeight
            const lineHeight = parseFloat(window.getComputedStyle(desc).lineHeight);
            const maxLines = 5;
            const maxHeight = lineHeight * maxLines;

            // Tạm bỏ collapsed để đo
            desc.classList.remove("collapsed");
            const fullHeight = desc.scrollHeight;
            desc.classList.add("collapsed");

            console.log("Full height:", fullHeight, "Max height:", maxHeight, "Line height:", lineHeight);

            // Nếu nội dung ngắn (không vượt quá 5 dòng)
            if (fullHeight <= maxHeight + 10) { // +10 để tránh sai số
                console.log("Nội dung ngắn, ẩn nút");
                btn.style.display = "none";
                desc.classList.remove("collapsed");
            } else {
                console.log("Nội dung dài, hiển thị nút");
                btn.style.display = "inline-block";
            }

            // Xử lý click
            btn.addEventListener("click", function () {
                const isCollapsed = desc.classList.toggle("collapsed");
                btn.textContent = isCollapsed ? "Xem thêm" : "Thu gọn";
                console.log("Toggle clicked. Collapsed:", isCollapsed);
            });
        });
    </script>

    <script src="<c:url value='/assets/js/main.js'/>"></script>

</body>

</html>
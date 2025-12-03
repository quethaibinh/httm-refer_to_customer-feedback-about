<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách sách - Hệ thống đánh giá và review sách</title>

    <!-- Font & Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">

    <!-- CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/products.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

    <style>
        /* Pagination Styles */
        .pagination-container {
            margin: 30px 0;
        }

        .pagination-btn,
        .pagination-number {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 40px;
            height: 40px;
            padding: 0 12px;
            border: 1px solid var(--border-color);
            border-radius: 5px;
            background: white;
            color: var(--text-color);
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .pagination-btn:hover:not(.disabled),
        .pagination-number:hover:not(.active) {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }

        .pagination-number.active {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
            cursor: default;
        }

        .pagination-btn.disabled {
            background: var(--light-color);
            color: #ccc;
            cursor: not-allowed;
            border-color: var(--border-color);
        }

        .pagination-dots {
            display: inline-flex;
            align-items: center;
            padding: 0 5px;
            color: #999;
        }
    </style>
</head>

<body>
    <!-- Header -->
    <c:import url="./layout/header.jsp" />

    <!-- Products Header -->
    <div class="products-header">
        <div class="container">
            <c:choose>
                <c:when test="${not empty searchKeyword}">
                    <h1>Kết quả tìm kiếm: "${searchKeyword}"</h1>
                    <p>
                        Tìm thấy <strong>${totalBooks}</strong> cuốn sách phù hợp với từ khóa của bạn
                        <a href="${pageContext.request.contextPath}/member/books"
                            style="margin-left: 15px; color: #007bff; text-decoration: none;">
                            <i class="fas fa-arrow-left"></i> Quay lại danh sách đầy đủ
                        </a>
                    </p>
                </c:when>
                <c:otherwise>
                    <h1>Khám phá thế giới sách</h1>
                    <p>Tìm kiếm, đánh giá và chia sẻ cảm nhận của bạn về những cuốn sách yêu thích</p>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- Products Section -->
    <section class="products-section">
        <div class="container">
            <div class="filter-container">
                <!-- Sidebar -->


                <!-- Product Grid -->
                <div class="filter-content">
                    <div class="products-options">
                        <div class="products-count">
                            Hiển thị <strong>${(currentPage - 1) * pageSize + 1}-${currentPage * pageSize > totalBooks ?
                                totalBooks : currentPage * pageSize}</strong> trên <strong>${totalBooks}</strong> kết
                            quả
                        </div>
                        <div class="products-sort">
                            <span class="sort-label">Sắp xếp theo:</span>
                            <select class="sort-select">
                                <option>Mới nhất</option>
                                <option>Đánh giá cao nhất</option>
                                <option>Giá thấp đến cao</option>
                                <option>Giá cao đến thấp</option>
                                <option>Tên A-Z</option>
                                <option>Tên Z-A</option>
                            </select>
                            <div class="view-options">
                                <div class="view-btn active" data-view="grid">
                                    <i class="fas fa-th-large"></i>
                                </div>
                                <div class="view-btn" data-view="list">
                                    <i class="fas fa-list"></i>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Product list -->
                    <div class="products-grid" id="products-container">
                        <c:choose>
                            <c:when test="${not empty books}">
                                <c:forEach var="book" items="${books}">
                                    <div class="col-4 col-md-6 col-sm-12">
                                        <div class="product-card">
                                            <div class="product-img">
                                                <c:choose>
                                                    <c:when test="${not empty book.thumbnail}">
                                                        <img src="${book.thumbnail}" alt="${book.name}">
                                                    </c:when>
                                                    <c:otherwise>
                                                        <img src="${pageContext.request.contextPath}/assets/images/product1.jpg"
                                                            alt="${book.name}">
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div class="product-info">
                                                <h3 class="product-title">${book.name}</h3>
                                                <h4 class="product-author">
                                                    <c:choose>
                                                        <c:when test="${not empty book.bookAuthors}">
                                                            <c:forEach var="author" items="${book.bookAuthors}"
                                                                varStatus="status">
                                                                ${author.author.name}<c:if test="${!status.last}">,
                                                                </c:if>
                                                            </c:forEach>
                                                        </c:when>
                                                        <c:otherwise>
                                                            Chưa có tác giả
                                                        </c:otherwise>
                                                    </c:choose>
                                                </h4>
                                                <div class="product-meta">
                                                    <span class="book-category">
                                                        <c:choose>
                                                            <c:when test="${not empty book.bookCategories}">
                                                                <c:forEach var="category" items="${book.bookCategories}"
                                                                    varStatus="status" end="0">
                                                                    ${category.category.name}
                                                                </c:forEach>
                                                            </c:when>
                                                            <c:otherwise>
                                                                Chưa phân loại
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </span>

                                                </div>
                                                <div style="display: flex; gap: 20px; justify-content: space-between;">
                                                    <a href="${pageContext.request.contextPath}/member/book/${book.id}"
                                                        class="btn btn-outline">Chi tiết</a>
                                                    <button class="btn btn-outline"
                                                        onclick="addToCompare('${book.id}', '${book.name}')">
                                                        <i class="fas fa-exchange-alt"></i> Thêm vào so sánh
                                                    </button>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <div class="col-12">
                                    <div
                                        style="text-align: center; padding: 80px 20px; background: #f8f9fa; border-radius: 10px; margin: 20px 0;">
                                        <i class="fas fa-search"
                                            style="font-size: 64px; color: #ddd; margin-bottom: 20px;"></i>
                                        <c:choose>
                                            <c:when test="${not empty searchKeyword}">
                                                <h3 style="color: #666; margin-bottom: 10px;">Không tìm thấy kết quả cho
                                                    "${searchKeyword}"</h3>
                                                <p style="color: #999; margin-bottom: 20px;">Vui lòng thử lại với từ
                                                    khóa khác</p>
                                                <a href="${pageContext.request.contextPath}/member/books"
                                                    class="btn btn-primary"
                                                    style="display: inline-block; padding: 10px 30px; background: #007bff; color: white; text-decoration: none; border-radius: 5px;">
                                                    <i class="fas fa-arrow-left"></i> Xem tất cả sách
                                                </a>
                                            </c:when>
                                            <c:otherwise>
                                                <p style="color: #999;">Không có sách nào trong hệ thống.</p>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <!-- Pagination - Chỉ hiển thị khi có sách -->
                    <c:if test="${not empty books && totalBooks > 0}">
                        <!-- Pagination Info -->
                        <div style="text-align: center; margin-top: 30px; color: #666;">
                            Hiển thị ${(currentPage - 1) * pageSize + 1} - ${currentPage * pageSize > totalBooks ?
                            totalBooks : currentPage * pageSize}
                            trên tổng ${totalBooks} cuốn sách
                        </div>

                        <!-- Pagination - Chỉ hiển thị khi có nhiều hơn 1 trang -->
                        <c:if test="${totalPages > 1}">
                            <div class="pagination-container"
                                style="display: flex; justify-content: center; align-items: center; margin-top: 15px; gap: 10px;">
                                <!-- Previous Button -->
                                <c:choose>
                                    <c:when test="${currentPage > 1}">
                                        <c:choose>
                                            <c:when test="${not empty searchKeyword}">
                                                <a href="?keyword=${searchKeyword}&page=${currentPage - 1}&size=${pageSize}"
                                                    class="pagination-btn">
                                                    <i class="fas fa-chevron-left"></i>
                                                </a>
                                            </c:when>
                                            <c:otherwise>
                                                <a href="?page=${currentPage - 1}&size=${pageSize}"
                                                    class="pagination-btn">
                                                    <i class="fas fa-chevron-left"></i>
                                                </a>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="pagination-btn disabled">
                                            <i class="fas fa-chevron-left"></i>
                                        </span>
                                    </c:otherwise>
                                </c:choose>

                                <!-- Page Numbers -->
                                <div class="pagination-numbers" style="display: flex; gap: 5px;">
                                    <c:forEach var="i" begin="1" end="${totalPages}">
                                        <c:choose>
                                            <c:when test="${i == currentPage}">
                                                <span class="pagination-number active">${i}</span>
                                            </c:when>
                                            <c:when
                                                test="${i == 1 || i == totalPages || (i >= currentPage - 2 && i <= currentPage + 2)}">
                                                <c:choose>
                                                    <c:when test="${not empty searchKeyword}">
                                                        <a href="?keyword=${searchKeyword}&page=${i}&size=${pageSize}"
                                                            class="pagination-number">${i}</a>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <a href="?page=${i}&size=${pageSize}"
                                                            class="pagination-number">${i}</a>
                                                    </c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:when test="${i == currentPage - 3 || i == currentPage + 3}">
                                                <span class="pagination-dots">...</span>
                                            </c:when>
                                        </c:choose>
                                    </c:forEach>
                                </div>

                                <!-- Next Button -->
                                <c:choose>
                                    <c:when test="${currentPage < totalPages}">
                                        <c:choose>
                                            <c:when test="${not empty searchKeyword}">
                                                <a href="?keyword=${searchKeyword}&page=${currentPage + 1}&size=${pageSize}"
                                                    class="pagination-btn">
                                                    <i class="fas fa-chevron-right"></i>
                                                </a>
                                            </c:when>
                                            <c:otherwise>
                                                <a href="?page=${currentPage + 1}&size=${pageSize}"
                                                    class="pagination-btn">
                                                    <i class="fas fa-chevron-right"></i>
                                                </a>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="pagination-btn disabled">
                                            <i class="fas fa-chevron-right"></i>
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </c:if>
                    </c:if>

                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <c:import url="./layout/footer.jsp" />

    <!-- Scripts -->
    <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
    <script>
        document.querySelectorAll('.view-btn').forEach(btn => {
            btn.addEventListener('click', function () {
                document.querySelectorAll('.view-btn').forEach(b => b.classList.remove('active'));
                this.classList.add('active');
                const viewType = this.getAttribute('data-view');
                const productsContainer = document.getElementById('products-container');
                if (viewType === 'list') {
                    productsContainer.classList.add('products-list');
                } else {
                    productsContainer.classList.remove('products-list');
                }
            });
        });

        // So sánh sách
        function addToCompare(bookId, bookName) {
            fetch('${pageContext.request.contextPath}/member/compare/add/' + bookId, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    }
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert(data.message || 'Đã thêm vào danh sách so sánh!');
                        // Có thể thêm notification đẹp hơn ở đây
                    } else {
                        alert(data.message || 'Có lỗi xảy ra!');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('Có lỗi xảy ra khi thêm sách vào so sánh!');
                });
        }
    </script>
</body>

</html>
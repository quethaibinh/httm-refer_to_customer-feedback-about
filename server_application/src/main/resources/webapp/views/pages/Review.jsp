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
            border: 1px solid #ddd;
            border-radius: 5px;
            background: white;
            color: #333;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .pagination-btn:hover:not(.disabled),
        .pagination-number:hover:not(.active) {
            background: #007bff;
            color: white;
            border-color: #007bff;
        }

        .pagination-number.active {
            background: #007bff;
            color: white;
            border-color: #007bff;
            cursor: default;
        }

        .pagination-btn.disabled {
            background: #f5f5f5;
            color: #ccc;
            cursor: not-allowed;
            border-color: #ddd;
        }

        .pagination-dots {
            display: inline-flex;
            align-items: center;
            padding: 0 5px;
            color: #999;
        }

        /* Book Description Styles */
        #bookDescription.collapsed {
            display: -webkit-box;
            -webkit-line-clamp: 5;
            -webkit-box-orient: vertical;
            overflow: hidden;
            max-height: 120px;
        }

        .btn-read-more {
            background: none;
            border: none;
            color: #007bff;
            cursor: pointer;
            padding: 5px 0;
            font-weight: 500;
            margin-top: 10px;
        }

        .btn-read-more:hover {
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
            <span>${book.name}</span>
        </div>
    </div>

    <!-- Product Detail Section -->
    <section class="product-detail">
        <div class="container">
            <div class="row">

                <!-- Product Info -->
                <div class="col-12 col-md-8">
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

                        <!-- Analytics Section -->
                        <div class="card mb-4">
                            <div class="card-header">
                                <h3>Thống kê & Phân tích</h3>
                            </div>
                            <div class="card-body">
                                <div class="analytics-tabs">
                                    <button class="analytics-tab active" data-target="none">
                                        <i class="fas fa-book"></i> Tổng quan
                                    </button>
                                    <button class="analytics-tab" data-target="sentiment">
                                        <i class="fas fa-chart-line"></i> Thống kê cảm xúc
                                    </button>
                                    <button class="analytics-tab" data-target="aspect">
                                        <i class="fas fa-list-ul"></i> Đánh giá khía cạnh
                                    </button>
                                </div>

                                <div id="analytics-content">
                                    <div class="analytics-message">
                                        <i class="fas fa-info-circle"></i>
                                        <p>Chọn loại phân tích bạn muốn xem ở trên.</p>
                                    </div>

                                    <!-- Thống kê cảm xúc tổng thể -->
                                    <div class="analytics-panel" id="sentiment-panel" style="display: none;">
                                        <h4>Thống kê cảm xúc tổng thể</h4>
                                        <c:choose>
                                            <c:when test="${not empty sentimentOverall}">
                                                <div class="sentiment-overview mb-3"
                                                    style="display: flex; gap: 20px; justify-content: center; flex-wrap: wrap;">
                                                    <div class="sentiment-stat"
                                                        style="text-align: center; padding: 15px; background: #f8f9fa; border-radius: 8px; min-width: 120px;">
                                                        <span class="sentiment-number sentiment-positive"
                                                            style="display: block; font-size: 32px; font-weight: bold; color: #2ecc71;">
                                                            ${String.format("%.1f", sentimentOverall.positive * 100)}%
                                                        </span>
                                                        <span style="color: #666; font-size: 14px;">Tích cực</span>
                                                    </div>
                                                    <div class="sentiment-stat"
                                                        style="text-align: center; padding: 15px; background: #f8f9fa; border-radius: 8px; min-width: 120px;">
                                                        <span class="sentiment-number sentiment-neutral"
                                                            style="display: block; font-size: 32px; font-weight: bold; color: #95a5a6;">
                                                            ${String.format("%.1f", sentimentOverall.netrual * 100)}%
                                                        </span>
                                                        <span style="color: #666; font-size: 14px;">Trung lập</span>
                                                    </div>
                                                    <div class="sentiment-stat"
                                                        style="text-align: center; padding: 15px; background: #f8f9fa; border-radius: 8px; min-width: 120px;">
                                                        <span class="sentiment-number sentiment-negative"
                                                            style="display: block; font-size: 32px; font-weight: bold; color: #e74c3c;">
                                                            ${String.format("%.1f", sentimentOverall.negative * 100)}%
                                                        </span>
                                                        <span style="color: #666; font-size: 14px;">Tiêu cực</span>
                                                    </div>
                                                </div>

                                                <!-- Biểu đồ cột cho sentiment tổng thể -->
                                                <div class="chart-container" style="margin-top: 30px;">
                                                    <canvas id="sentimentChart" height="250"></canvas>
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <p style="text-align: center; color: #999; padding: 30px 0;">
                                                    Chưa có dữ liệu thống kê cảm xúc.
                                                </p>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>

                                    <!-- Đánh giá theo khía cạnh -->
                                    <div class="analytics-panel" id="aspect-panel" style="display: none;">
                                        <h4>Đánh giá theo khía cạnh</h4>
                                        <c:choose>
                                            <c:when test="${not empty sentimentAspect}">
                                                <c:forEach var="aspect" items="${sentimentAspect}">
                                                    <div class="aspect-sentiment"
                                                        style="margin-bottom: 25px; background: #f8f9fa; padding: 20px; border-radius: 8px;">
                                                        <div class="aspect-title" style="margin-bottom: 15px;">
                                                            <h5 style="margin: 0; color: #333;">
                                                                <c:choose>
                                                                    <c:when test="${aspect.aspectCode == 'noi_dung'}">📖
                                                                        Nội dung</c:when>
                                                                    <c:when test="${aspect.aspectCode == 'hinh_thuc'}">
                                                                        🎨 Hình thức</c:when>
                                                                    <c:when test="${aspect.aspectCode == 'gia_ca'}">💰
                                                                        Giá cả</c:when>
                                                                    <c:when test="${aspect.aspectCode == 'giao_hang'}">
                                                                        🚚 Giao hàng</c:when>
                                                                    <c:when test="${aspect.aspectCode == 'dich_vu'}">🛎️
                                                                        Dịch vụ</c:when>
                                                                    <c:otherwise>${aspect.aspectCode}</c:otherwise>
                                                                </c:choose>
                                                            </h5>
                                                        </div>

                                                        <!-- Progress bars cho mỗi sentiment -->
                                                        <div class="aspect-progress-group"
                                                            style="display: flex; flex-direction: column; gap: 10px;">
                                                            <!-- Positive -->
                                                            <div class="progress-item">
                                                                <div
                                                                    style="display: flex; justify-content: space-between; margin-bottom: 5px;">
                                                                    <span style="font-size: 13px; color: #666;">Tích
                                                                        cực</span>
                                                                    <span
                                                                        style="font-size: 13px; font-weight: bold; color: #2ecc71;">
                                                                        ${String.format("%.1f", aspect.positive * 100)}%
                                                                    </span>
                                                                </div>
                                                                <div class="aspect-progress"
                                                                    style="background: #e0e0e0; height: 10px; border-radius: 5px; overflow: hidden;">
                                                                    <div class="aspect-progress-bar"
                                                                        style="width: ${aspect.positive * 100}%; height: 100%; background: #2ecc71; transition: width 0.3s ease;">
                                                                    </div>
                                                                </div>
                                                            </div>

                                                            <!-- Neutral -->
                                                            <div class="progress-item">
                                                                <div
                                                                    style="display: flex; justify-content: space-between; margin-bottom: 5px;">
                                                                    <span style="font-size: 13px; color: #666;">Trung
                                                                        lập</span>
                                                                    <span
                                                                        style="font-size: 13px; font-weight: bold; color: #95a5a6;">
                                                                        ${String.format("%.1f", aspect.netrual * 100)}%
                                                                    </span>
                                                                </div>
                                                                <div class="aspect-progress"
                                                                    style="background: #e0e0e0; height: 10px; border-radius: 5px; overflow: hidden;">
                                                                    <div class="aspect-progress-bar"
                                                                        style="width: ${aspect.netrual * 100}%; height: 100%; background: #95a5a6; transition: width 0.3s ease;">
                                                                    </div>
                                                                </div>
                                                            </div>

                                                            <!-- Negative -->
                                                            <div class="progress-item">
                                                                <div
                                                                    style="display: flex; justify-content: space-between; margin-bottom: 5px;">
                                                                    <span style="font-size: 13px; color: #666;">Tiêu
                                                                        cực</span>
                                                                    <span
                                                                        style="font-size: 13px; font-weight: bold; color: #e74c3c;">
                                                                        ${String.format("%.1f", aspect.negative * 100)}%
                                                                    </span>
                                                                </div>
                                                                <div class="aspect-progress"
                                                                    style="background: #e0e0e0; height: 10px; border-radius: 5px; overflow: hidden;">
                                                                    <div class="aspect-progress-bar"
                                                                        style="width: ${aspect.negative * 100}%; height: 100%; background: #e74c3c; transition: width 0.3s ease;">
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </c:forEach>
                                            </c:when>
                                            <c:otherwise>
                                                <p style="text-align: center; color: #999; padding: 30px 0;">
                                                    Chưa có dữ liệu đánh giá theo khía cạnh.
                                                </p>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <%-- Danh sách đánh giá --%>
            <div class="review-list mt-4">
                <h3 class="mb-3">Đánh giá từ độc giả (${totalItems != null ? totalItems : 0})</h3>

                <div class="filter-chips mb-4">
                    <div class="chip active" data-filter="all">Tất cả</div>
                    <div class="chip" data-filter="positive">Tích cực</div>
                    <div class="chip" data-filter="negative">Tiêu cực</div>
                    <div class="chip" data-filter="noi_dung">Nội dung</div>
                    <div class="chip" data-filter="gia_ca">Giá cả</div>
                    <div class="chip" data-filter="hinh_thuc">Hình thức</div>
                    <div class="chip" data-filter="dich_vu">Dịch vụ</div>
                    <div class="chip" data-filter="giao_hang">Giao hàng</div>
                </div>

                <c:choose>
                    <c:when test="${not empty reviews}">
                        <c:forEach var="review" items="${reviews}">
                                <div class="card-body">
                                    <div class="review-header">
                                        <div class="reviewer">
                                            <img src="<c:url value='/assets/images/avatar-default-icon.png'/>"
                                                alt="User"
                                                style="width: 30px; height: 30px; border-radius: 50%; margin-right: 10px;">
                                            ${review.getSoucre()}
                                        </div>
                                        <div class="review-date">
                                            ${review.getCreateAt().toLocalDate()}
                                        </div>
                                    </div>
                                    <div class="product-rating mb-2">
                                        <div class="star-rating">
                                            <c:forEach var="i" begin="1" end="5">
                                                <i class="<c:out value='${i <= review.rating ? " fas fa-star"
                                                    : "far fa-star" }' />"></i>
                                            </c:forEach>
                                        </div>
                                    </div>
                                    <div class="review-content">
                                        <p>${review.rawText}</p>
                                    </div>
                                    <!-- <div class="review-actions">
                                        <div class="review-action" onclick="voteReview('r3', true)" data-review="r3">
                                            <i class="far fa-thumbs-up"></i>
                                            Hữu ích
                                            <span class="count">28</span>
                                        </div>
                                        <div class="review-action" onclick="voteReview('r3', false)" data-review="r3">
                                            <i class="far fa-thumbs-down"></i>
                                            Không hữu ích
                                            <span class="count">12</span>
                                        </div>
                                    </div> -->
                                </div>
                        </c:forEach>

                        <!-- Pagination Info - Luôn hiển thị -->
                        <div style="text-align: center; margin-top: 30px; color: #666;">
                            Hiển thị ${(currentPage - 1) * pageSize + 1} - ${currentPage * pageSize > totalItems ?
                            totalItems : currentPage * pageSize}
                            trên tổng ${totalItems} đánh giá
                        </div>

                        <!-- Pagination - Chỉ hiển thị khi có nhiều hơn 1 trang -->
                        <c:if test="${totalPages > 1}">
                            <div class="pagination-container"
                                style="display: flex; justify-content: center; align-items: center; margin-top: 15px; gap: 10px;">
                                <!-- Previous Button -->
                                <c:if test="${currentPage > 1}">
                                    <a href="?page=${currentPage - 1}&size=${pageSize}" class="pagination-btn">
                                        <i class="fas fa-chevron-left"></i>
                                    </a>
                                </c:if>
                                <c:if test="${currentPage == 1}">
                                    <span class="pagination-btn disabled">
                                        <i class="fas fa-chevron-left"></i>
                                    </span>
                                </c:if>

                                <!-- Page Numbers -->
                                <div class="pagination-numbers" style="display: flex; gap: 5px;">
                                    <c:forEach var="i" begin="1" end="${totalPages}">
                                        <c:choose>
                                            <c:when test="${i == currentPage}">
                                                <span class="pagination-number active">${i}</span>
                                            </c:when>
                                            <c:when
                                                test="${i == 1 || i == totalPages || (i >= currentPage - 2 && i <= currentPage + 2)}">
                                                <a href="?page=${i}&size=${pageSize}" class="pagination-number">${i}</a>
                                            </c:when>
                                            <c:when test="${i == currentPage - 3 || i == currentPage + 3}">
                                                <span class="pagination-dots">...</span>
                                            </c:when>
                                        </c:choose>
                                    </c:forEach>
                                </div>

                                <!-- Next Button -->
                                <c:if test="${currentPage < totalPages}">
                                    <a href="?page=${currentPage + 1}&size=${pageSize}" class="pagination-btn">
                                        <i class="fas fa-chevron-right"></i>
                                    </a>
                                </c:if>
                                <c:if test="${currentPage == totalPages}">
                                    <span class="pagination-btn disabled">
                                        <i class="fas fa-chevron-right"></i>
                                    </span>
                                </c:if>
                            </div>
                        </c:if>
                    </c:when>
                    <c:otherwise>
                        <div class="card">
                            <div class="card-body" style="text-align: center; padding: 50px 0;">
                                <i class="fas fa-comments"
                                    style="font-size: 48px; color: #ddd; margin-bottom: 20px;"></i>
                                <p style="color: #999;">Chưa có đánh giá nào cho cuốn sách này.</p>
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <c:import url="./layout/footer.jsp" />

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            // Window variable to track if sentiment chart is initialized
            window.sentimentChartInitialized = false;

            // Analytics Tabs
            const analyticsTabs = document.querySelectorAll('.analytics-tab');
            const analyticsPanels = document.querySelectorAll('.analytics-panel');
            const analyticsMessage = document.querySelector('.analytics-message');

            analyticsTabs.forEach(tab => {
                tab.addEventListener('click', function () {
                    // Update active tab
                    analyticsTabs.forEach(t => t.classList.remove('active'));
                    this.classList.add('active');

                    // Show/hide panels
                    const target = this.getAttribute('data-target');

                    // Hide all panels first
                    analyticsPanels.forEach(panel => panel.style.display = 'none');

                    if (target === 'none') {
                        analyticsMessage.style.display = 'flex';
                    } else {
                        analyticsMessage.style.display = 'none';
                        document.getElementById(target + '-panel').style.display = 'block';

                        // Initialize chart if sentiment panel is shown
                        if (target === 'sentiment' && !window.sentimentChartInitialized) {
                            initSentimentChart();
                            window.sentimentChartInitialized = true;
                        }
                    }
                });
            });

            function initSentimentChart() {
                const sentimentCtx = document.getElementById('sentimentChart');
                if (!sentimentCtx) return;

                // Lấy dữ liệu từ backend (JSP variables)
                const positivePercent = ${sentimentOverall != null ? sentimentOverall.positive * 100 : 0};
                const neutralPercent = ${sentimentOverall != null ? sentimentOverall.netrual * 100 : 0};
                const negativePercent = ${sentimentOverall != null ? sentimentOverall.negative * 100 : 0};

                new Chart(sentimentCtx, {
                    type: 'bar',
                    data: {
                        labels: ['Tích cực', 'Trung lập', 'Tiêu cực'],
                        datasets: [{
                            label: 'Tỷ lệ phần trăm',
                            data: [positivePercent, neutralPercent, negativePercent],
                            backgroundColor: [
                                'rgba(46, 204, 113, 0.8)',
                                'rgba(149, 165, 166, 0.8)',
                                'rgba(231, 76, 60, 0.8)'
                            ],
                            borderColor: [
                                '#2ecc71',
                                '#95a5a6',
                                '#e74c3c'
                            ],
                            borderWidth: 2
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: {
                            legend: {
                                display: false
                            },
                            tooltip: {
                                callbacks: {
                                    label: function (context) {
                                        return context.parsed.y.toFixed(1) + '%';
                                    }
                                }
                            }
                        },
                        scales: {
                            y: {
                                beginAtZero: true,
                                max: 100,
                                ticks: {
                                    callback: function (value) {
                                        return value + '%';
                                    }
                                }
                            }
                        }
                    }
                });
            }

            // Filter reviews
            const filterChips = document.querySelectorAll('.filter-chips .chip');
            const reviewItems = document.querySelectorAll('.review-item');

            filterChips.forEach(chip => {
                chip.addEventListener('click', function () {
                    const filter = this.getAttribute('data-filter');

                    // Update active chip
                    filterChips.forEach(c => {
                        c.classList.remove('active');
                    });
                    this.classList.add('active');

                    // Filter reviews
                    reviewItems.forEach(item => {
                        if (filter === 'all') {
                            item.style.display = 'block';
                        } else if (filter === 'positive') {
                            if (item.getAttribute('data-sentiment') === 'positive') {
                                item.style.display = 'block';
                            } else {
                                item.style.display = 'none';
                            }
                        } else if (filter === 'negative') {
                            if (item.getAttribute('data-sentiment') === 'negative') {
                                item.style.display = 'block';
                            } else {
                                item.style.display = 'none';
                            }
                        } else {
                            // Filter by aspect
                            const aspects = item.getAttribute('data-aspects').split(
                                ',');
                            if (aspects.includes(filter)) {
                                item.style.display = 'block';
                            } else {
                                item.style.display = 'none';
                            }
                        }
                    });
                });
            });

            // Handle review submission
            const submitBtn = document.getElementById('submit-review');
            const reviewForm = document.getElementById('review-form');
            const reviewModal = document.getElementById('reviewModal');

            submitBtn.addEventListener('click', function () {
                const rating = document.getElementById('rating').value;
                const content = document.getElementById('content').value;

                if (!rating) {
                    alert('Vui lòng chọn số sao đánh giá');
                    return;
                }

                if (!content || content.trim() === '') {
                    alert('Vui lòng nhập nội dung đánh giá');
                    return;
                }

                // Simulate API call
                setTimeout(function () {
                    // Close modal
                    reviewModal.classList.remove('show');
                    document.body.style.overflow = '';

                    // Reset form
                    reviewForm.reset();
                    document.querySelectorAll('.star-input i').forEach(star => {
                        star.classList.remove('active');
                    });

                    // Show success message
                    showAlert('Đánh giá của bạn đã được gửi thành công và đang chờ xét duyệt!',
                        'success');
                }, 1000);
            });

            // Star rating in review form
            const stars = document.querySelectorAll('.star-input i');
            const ratingInput = document.getElementById('rating');

            stars.forEach((star, index) => {
                star.addEventListener('click', function () {
                    ratingInput.value = index + 1;

                    // Update stars UI
                    stars.forEach((s, i) => {
                        if (i <= index) {
                            s.classList.remove('far');
                            s.classList.add('fas');
                        } else {
                            s.classList.remove('fas');
                            s.classList.add('far');
                        }
                    });
                });
            });

            // Toggle Book Description
            const toggleBtn = document.getElementById('toggleDescription');
            const description = document.getElementById('bookDescription');

            if (toggleBtn && description) {
                toggleBtn.addEventListener('click', function() {
                    if (description.classList.contains('collapsed')) {
                        // Tạm thời bỏ class để đo chiều cao thật
                        description.classList.remove('collapsed');
                        const fullHeight = description.scrollHeight;
                        description.classList.add('collapsed');
                        
                        // Kiểm tra nếu nội dung thực sự dài hơn
                        if (fullHeight > 120) {
                            description.classList.remove('collapsed');
                            toggleBtn.textContent = 'Thu gọn';
                        }
                    } else {
                        description.classList.add('collapsed');
                        toggleBtn.textContent = 'Xem thêm';
                    }
                });
            }
        });

        function showAlert(message, type = 'info') {
            const alertContainer = document.querySelector('.alert-container');

            const alert = document.createElement('div');
            alert.className = `alert alert-${type}`;
            alert.textContent = message;

            alertContainer.appendChild(alert);

            setTimeout(function () {
                alert.remove();
            }, 3000);
        }
    </script>

    <script src="<c:url value='/assets/js/main.js'/>"></script>

</body>

</html>
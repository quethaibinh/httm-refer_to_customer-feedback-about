<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang chủ - Hệ thống đánh giá và review sách</title>

    <!-- Font và CSS -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap"
          rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/categories-authors.css">
</head>

<body>
    <!-- Header -->
    <c:import url="./pages/layout/header.jsp" />

    <!-- Hero Section -->
    <section class="hero">
        <div class="container">
            <h1>Khám phá thế giới qua từng trang sách</h1>
            <p>Tham khảo hàng ngàn đánh giá sách từ cộng đồng giúp bạn tìm được những cuốn phù hợp nhất.</p>
            <a href="${pageContext.request.contextPath}/member/books" class="btn btn-secondary">Khám phá ngay</a>
        </div>
    </section>

    <!-- How It Works -->
        <section class="section">
            <div class="container">
                <h2 class="section-title">Cách hệ thống hoạt động</h2>
                <p class="section-subtitle">Trí tuệ nhân tạo phân tích cảm xúc và phản hồi của khách hàng để đưa ra thông
                    tin hữu ích nhất</p>

                <div class="row">
                    <div class="col-4 col-md-6 col-sm-12">
                        <div class="card text-center">
                            <div class="card-body">
                                <div style="font-size: 3rem; color: var(--primary-color); margin-bottom: 20px;">
                                    <i class="fas fa-comment-dots"></i>
                                </div>
                                <h3>Thu thập đánh giá</h3>
                                <p>Hệ thống thu thập đánh giá từ người dùng thực và lọc ra các đánh giá spam để đảm bảo
                                    thông tin chất lượng.</p>
                            </div>
                        </div>
                    </div>

                    <div class="col-4 col-md-6 col-sm-12">
                        <div class="card text-center">
                            <div class="card-body">
                                <div style="font-size: 3rem; color: var(--primary-color); margin-bottom: 20px;">
                                    <i class="fas fa-brain"></i>
                                </div>
                                <h3>Phân tích cảm xúc</h3>
                                <p>Công nghệ AI phân tích cảm xúc tổng thể và theo từng khía cạnh của sản phẩm từ nội dung
                                    đánh giá.</p>
                            </div>
                        </div>
                    </div>

                    <div class="col-4 col-md-6 col-sm-12">
                        <div class="card text-center">
                            <div class="card-body">
                                <div style="font-size: 3rem; color: var(--primary-color); margin-bottom: 20px;">
                                    <i class="fas fa-chart-pie"></i>
                                </div>
                                <h3>Thống kê trực quan</h3>
                                <p>Kết quả được hiển thị dưới dạng biểu đồ và thống kê trực quan giúp dễ dàng đưa ra quyết
                                    định mua sắm.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="section" style="background-color: var(--primary-color); color: white;">
            <div class="container text-center">
                <h2>Tham khảo đánh giá các cuốn sách một cách trực quan</h2>
                <p class="mb-4">So sánh các cuốn sách để đưa ra sự lựa chọn tốt nhất</p>
                <a href="${pageContext.request.contextPath}/member/compare" class="btn btn-secondary">So sánh ngay</a>
            </div>
        </section>

    <!-- Footer -->
    <c:import url="./pages/layout/footer.jsp" />

    <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
</body>
</html>

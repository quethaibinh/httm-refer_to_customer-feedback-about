<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>So sánh sách - Hệ thống đánh giá và review sách</title>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">

    <link rel="stylesheet" href="<c:url value='/assets/css/compare.css'/>">
    <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">


</head>

<body>
    <!-- Header -->
    <c:import url="./layout/header.jsp" />

    <!-- Compare Header -->
    <div class="compare-header"
        style="background-color: var(--light-color); padding: 40px 0; margin-bottom: 30px; text-align: center;">
        <div class="container">
            <h1 style="font-size: 2rem; margin-bottom: 15px; color: var(--dark-color);">
                <i class="fas fa-exchange-alt"></i> So sánh sách
            </h1>
            <p style="color: var(--text-color); max-width: 700px; margin: 0 auto;">
                So sánh chi tiết các cuốn sách để tìm ra lựa chọn tốt nhất cho bạn
            </p>
            <p style="font-size: 0.9rem; margin-top: 15px; color: var(--primary-color);">
                <i class="fas fa-info-circle"></i> Bạn có thể so sánh tối đa ${maxCompare != null ? maxCompare : 4} cuốn
                sách cùng lúc
            </p>
        </div>
    </div>

    <!-- Compare Section -->
    <section class="compare-section">
        <div class="container">
            <c:choose>
                <c:when test="${not empty books && books.size() > 0}">
                    <!-- Hiển thị số lượng sách đang so sánh -->
                    <div
                        style="text-align: center; margin-bottom: 30px; padding: 15px; background: var(--light-color); border-radius: 8px; border: 1px solid var(--border-color);">
                        <h3 style="color: var(--primary-color); margin: 0; font-size: 1.2rem; font-weight: 600;">
                            <i class="fas fa-check-circle"></i> Đang so sánh ${compareCount} cuốn sách
                        </h3>
                    </div>

                    <!-- Bảng so sánh -->
                    <div class="table-responsive"
                        style="overflow-x: auto; box-shadow: var(--shadow); border-radius: 8px;">
                        <table class="compare-table" style="width: 100%; border-collapse: collapse; background: white;">
                            <thead>
                                <tr style="background: var(--light-color);">
                                    <th
                                        style="position: sticky; left: 0; background: var(--light-color); z-index: 2; padding: 20px; min-width: 180px; font-weight: 600; color: var(--dark-color); border-bottom: 2px solid var(--border-color);">
                                        Thông tin
                                    </th>
                                    <c:forEach var="bookData" items="${booksData}">
                                        <th
                                            style="padding: 20px; min-width: 280px; text-align: center; position: relative; background: var(--light-color); border-bottom: 2px solid var(--border-color);">
                                            <button onclick="removeFromCompare(${bookData.book.id})"
                                                style="position: absolute; top: 10px; right: 10px; background: var(--danger-color); border: none; color: white; border-radius: 50%; width: 30px; height: 30px; cursor: pointer; font-size: 16px; transition: all 0.3s;"
                                                onmouseover="this.style.transform='scale(1.1)'"
                                                onmouseout="this.style.transform='scale(1)'" title="Xóa khỏi so sánh">
                                                <i class="fas fa-times"></i>
                                            </button>
                                        </th>
                                    </c:forEach>
                                </tr>
                            </thead>
                            <tbody>
                                <!-- Hình ảnh -->
                                <tr>
                                    <th
                                        style="position: sticky; left: 0; background: white; z-index: 1; padding: 20px; font-weight: 600; border-bottom: 1px solid var(--border-color); color: var(--text-color);">
                                        Hình ảnh
                                    </th>
                                    <c:forEach var="bookData" items="${booksData}">
                                        <td
                                            style="text-align: center; padding: 20px; border-bottom: 1px solid var(--border-color);">
                                            <img src="${bookData.book.thumbnail}" alt="${bookData.book.name}"
                                                style="width: 150px; height: 200px; object-fit: cover; border-radius: 8px; box-shadow: var(--shadow); transition: transform 0.3s;"
                                                onmouseover="this.style.transform='scale(1.05)'"
                                                onmouseout="this.style.transform='scale(1)'">
                                        </td>
                                    </c:forEach>
                                </tr>

                                <!-- Tên sách -->
                                <tr style="background: var(--light-color);">
                                    <th
                                        style="position: sticky; left: 0; background: var(--light-color); z-index: 1; padding: 20px; font-weight: 600; border-bottom: 1px solid var(--border-color); color: var(--text-color);">
                                        Tên sách
                                    </th>
                                    <c:forEach var="bookData" items="${booksData}">
                                        <td style="padding: 20px; border-bottom: 1px solid var(--border-color);">
                                            <a href="${pageContext.request.contextPath}/member/book/${bookData.book.id}"
                                                style="color: var(--primary-color); text-decoration: none; font-weight: 600; font-size: 1.1rem; display: block;"
                                                onmouseover="this.style.textDecoration='underline'"
                                                onmouseout="this.style.textDecoration='none'">
                                                ${bookData.book.name}
                                            </a>
                                        </td>
                                    </c:forEach>
                                </tr>

                                <!-- Tác giả -->
                                <tr>
                                    <th
                                        style="position: sticky; left: 0; background: white; z-index: 1; padding: 20px; font-weight: 600; border-bottom: 1px solid var(--border-color); color: var(--text-color);">
                                        Tác giả
                                    </th>
                                    <c:forEach var="bookData" items="${booksData}">
                                        <td style="padding: 20px; border-bottom: 1px solid var(--border-color);">
                                            <c:choose>
                                                <c:when test="${not empty bookData.book.bookAuthors}">
                                                    <div style="color: #666;">
                                                        <i class="fas fa-user-edit"
                                                            style="color: #999; margin-right: 8px;"></i>
                                                        <c:forEach var="author" items="${bookData.book.bookAuthors}"
                                                            varStatus="status">
                                                            <span style="font-weight: 400;">${author.author.name}</span>
                                                            <c:if test="${!status.last}">, </c:if>
                                                        </c:forEach>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="color: #999; font-style: italic;">Chưa có thông
                                                        tin</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </c:forEach>
                                </tr>

                                <!-- Đánh giá trung bình -->
                                <tr style="background: var(--light-color);">
                                    <th
                                        style="position: sticky; left: 0; background: var(--light-color); z-index: 1; padding: 20px; font-weight: 600; border-bottom: 1px solid var(--border-color); color: var(--text-color);">
                                        Đánh giá
                                    </th>
                                    <c:forEach var="bookData" items="${booksData}">
                                        <td style="padding: 20px; border-bottom: 1px solid var(--border-color);">
                                            <div
                                                style="display: flex; align-items: center; justify-content: center; gap: 10px;">
                                                <div class="star-rating"
                                                    style="color: var(--secondary-color); font-size: 1.1rem;">
                                                    <c:forEach var="i" begin="1" end="5">
                                                        <i class="<c:out value='${i <= bookData.avgRating ? " fas
                                                            fa-star" : "far fa-star" }' />"></i>
                                                    </c:forEach>
                                                </div>
                                                <span
                                                    style="font-weight: 600; font-size: 1rem; color: var(--dark-color);">
                                                    <fmt:formatNumber value="${bookData.avgRating}" pattern="#.#" />
                                                </span>
                                                <span style="color: #999; font-size: 0.85rem;">(${bookData.totalReviews}
                                                    đánh giá)</span>
                                            </div>
                                        </td>
                                    </c:forEach>
                                </tr>

                                <!-- Cảm xúc tích cực -->
                                <tr>
                                    <th
                                        style="position: sticky; left: 0; background: white; z-index: 1; padding: 20px; font-weight: 600; border-bottom: 1px solid var(--border-color); color: var(--text-color);">
                                        <i class="fas fa-smile"
                                            style="color: var(--success-color); margin-right: 8px;"></i>
                                        Cảm xúc tích cực
                                    </th>
                                    <c:forEach var="bookData" items="${booksData}">
                                        <td style="padding: 20px; border-bottom: 1px solid var(--border-color);">
                                            <c:choose>
                                                <c:when test="${bookData.sentimentOverall != null}">
                                                    <div style="display: flex; align-items: center; gap: 15px;">
                                                        <div
                                                            style="flex: 1; background: var(--light-color); height: 20px; border-radius: 10px; overflow: hidden; position: relative;">
                                                            <div
                                                                style="width: ${bookData.sentimentOverall.positive * 100}%; height: 100%; background: var(--success-color); transition: width 0.5s ease;">
                                                            </div>
                                                        </div>
                                                        <span
                                                            style="font-weight: 600; color: var(--success-color); min-width: 50px; font-size: 1rem;">
                                                            <fmt:formatNumber
                                                                value="${bookData.sentimentOverall.positive * 100}"
                                                                pattern="#.#" />%
                                                        </span>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="color: #999; font-style: italic;">Chưa có dữ
                                                        liệu</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </c:forEach>
                                </tr>

                                <!-- Cảm xúc tiêu cực -->
                                <tr style="background: var(--light-color);">
                                    <th
                                        style="position: sticky; left: 0; background: var(--light-color); z-index: 1; padding: 20px; font-weight: 600; border-bottom: 1px solid var(--border-color); color: var(--text-color);">
                                        <i class="fas fa-frown"
                                            style="color: var(--danger-color); margin-right: 8px;"></i>
                                        Cảm xúc tiêu cực
                                    </th>
                                    <c:forEach var="bookData" items="${booksData}">
                                        <td style="padding: 20px; border-bottom: 1px solid var(--border-color);">
                                            <c:choose>
                                                <c:when test="${bookData.sentimentOverall != null}">
                                                    <div style="display: flex; align-items: center; gap: 15px;">
                                                        <div
                                                            style="flex: 1; background: var(--light-color); height: 20px; border-radius: 10px; overflow: hidden; position: relative;">
                                                            <div
                                                                style="width: ${bookData.sentimentOverall.negative * 100}%; height: 100%; background: var(--danger-color); transition: width 0.5s ease;">
                                                            </div>
                                                        </div>
                                                        <span
                                                            style="font-weight: 600; color: var(--danger-color); min-width: 50px; font-size: 1rem;">
                                                            <fmt:formatNumber
                                                                value="${bookData.sentimentOverall.negative * 100}"
                                                                pattern="#.#" />%
                                                        </span>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="color: #999; font-style: italic;">Chưa có dữ
                                                        liệu</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </c:forEach>
                                </tr>

                                <!-- Số trang -->
                                <tr>
                                    <th
                                        style="position: sticky; left: 0; background: white; z-index: 1; padding: 20px; font-weight: 600; border-bottom: 1px solid var(--border-color); color: var(--text-color);">
                                        <i class="fas fa-file-alt"
                                            style="color: var(--primary-color); margin-right: 8px;"></i>
                                        Số trang
                                    </th>
                                    <c:forEach var="bookData" items="${booksData}">
                                        <td
                                            style="padding: 20px; border-bottom: 1px solid var(--border-color); text-align: center;">
                                            <span
                                                style="font-weight: 600; font-size: 1.1rem; color: var(--dark-color);">
                                                ${bookData.book.numberOfPage != null ? bookData.book.numberOfPage :
                                                'N/A'}
                                            </span>
                                            <span style="color: #777;"> trang</span>
                                        </td>
                                    </c:forEach>
                                </tr>

                                <!-- Ngôn ngữ -->
                                <tr style="background: var(--light-color);">
                                    <th
                                        style="position: sticky; left: 0; background: var(--light-color); z-index: 1; padding: 20px; font-weight: 600; border-bottom: 1px solid var(--border-color); color: var(--text-color);">
                                        <i class="fas fa-language"
                                            style="color: var(--primary-color); margin-right: 8px;"></i>
                                        Ngôn ngữ
                                    </th>
                                    <c:forEach var="bookData" items="${booksData}">
                                        <td
                                            style="padding: 20px; border-bottom: 1px solid var(--border-color); text-align: center;">
                                            <span style="font-weight: 500; color: #666; font-size: 1rem;">
                                                ${bookData.book.language != null ? bookData.book.language : 'N/A'}
                                            </span>
                                        </td>
                                    </c:forEach>
                                </tr>

                                <!-- Thể loại -->
                                <tr>
                                    <th
                                        style="position: sticky; left: 0; background: white; z-index: 1; padding: 20px; font-weight: 600; border-bottom: 1px solid var(--border-color); color: var(--text-color);">
                                        <i class="fas fa-tags"
                                            style="color: var(--secondary-color); margin-right: 8px;"></i>
                                        Thể loại
                                    </th>
                                    <c:forEach var="bookData" items="${booksData}">
                                        <td style="padding: 20px; border-bottom: 1px solid var(--border-color);">
                                            <c:choose>
                                                <c:when test="${not empty bookData.book.bookCategories}">
                                                    <div
                                                        style="display: flex; flex-wrap: wrap; gap: 6px; justify-content: center;">
                                                        <c:forEach var="category"
                                                            items="${bookData.book.bookCategories}">
                                                            <span
                                                                style="display: inline-block; background: var(--primary-color); color: white; padding: 5px 12px; border-radius: 15px; font-size: 0.85rem; font-weight: 500;">
                                                                ${category.category.name}
                                                            </span>
                                                        </c:forEach>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="color: #999; font-style: italic;">Chưa phân loại</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </c:forEach>
                                </tr>

                                <!-- Chi tiết -->
                                <tr style="background: var(--light-color);">
                                    <th
                                        style="position: sticky; left: 0; background: var(--light-color); z-index: 1; padding: 20px; font-weight: 600; color: var(--text-color);">
                                        Chi tiết
                                    </th>
                                    <c:forEach var="bookData" items="${booksData}">
                                        <td style="text-align: center; padding: 20px;">
                                            <a href="${pageContext.request.contextPath}/member/book/${bookData.book.id}"
                                                class="btn btn-primary">
                                                <i class="fas fa-eye"></i> Xem chi tiết
                                            </a>
                                        </td>
                                    </c:forEach>
                                </tr>
                            </tbody>
                        </table>
                    </div>

                    <!-- Action Buttons -->
                    <div style="text-align: center; margin: 40px 0;">
                        <a href="${pageContext.request.contextPath}/member/books" class="btn btn-primary"
                            style="margin: 0 10px;">
                            <i class="fas fa-plus"></i> Thêm sách khác
                        </a>
                        <button onclick="clearCompare()" class="btn btn-outline"
                            style="margin: 0 10px; border-color: var(--danger-color); color: var(--danger-color);"
                            onmouseover="this.style.backgroundColor='var(--danger-color)'; this.style.color='white'"
                            onmouseout="this.style.backgroundColor='transparent'; this.style.color='var(--danger-color)'">
                            <i class="fas fa-trash-alt"></i> Xóa tất cả
                        </button>
                    </div>
                </c:when>
                <c:otherwise>
                    <!-- Empty State -->
                    <div
                        style="text-align: center; padding: 80px 20px; background: var(--light-color); border-radius: 10px; margin: 40px 0;">
                        <i class="fas fa-balance-scale" style="font-size: 4rem; color: #ddd; margin-bottom: 30px;"></i>
                        <h2 style="font-size: 1.5rem; color: var(--dark-color); margin-bottom: 15px;">Chưa có sách nào
                            để so sánh</h2>
                        <p style="color: #777; font-size: 1rem; margin-bottom: 30px;">Hãy chọn các cuốn sách bạn muốn so
                            sánh từ danh sách sách</p>
                        <a href="${pageContext.request.contextPath}/member/books" class="btn btn-primary">
                            <i class="fas fa-arrow-left"></i> Quay lại danh sách sách
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <!-- Footer -->
    <c:import url="./layout/footer.jsp" />

    <script src="<c:url value='/assets/js/main.js'/>"></script>
    <script>
        // Xóa sách khỏi danh sách so sánh
        function removeFromCompare(bookId) {
            if (!confirm('Bạn có chắc muốn xóa sách này khỏi danh sách so sánh?')) {
                return;
            }

            fetch('${pageContext.request.contextPath}/member/compare/remove/' + bookId, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    }
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        // Reload page để cập nhật danh sách
                        location.reload();
                    } else {
                        alert(data.message || 'Có lỗi xảy ra!');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('Có lỗi xảy ra khi xóa sách!');
                });
        }

        // Xóa tất cả sách khỏi danh sách so sánh
        function clearCompare() {
            if (!confirm('Bạn có chắc muốn xóa tất cả sách khỏi danh sách so sánh?')) {
                return;
            }

            fetch('${pageContext.request.contextPath}/member/compare/clear', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    }
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        // Reload page
                        location.reload();
                    } else {
                        alert(data.message || 'Có lỗi xảy ra!');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('Có lỗi xảy ra khi xóa danh sách!');
                });
        }

        // Hiệu ứng hover cho các hàng trong bảng
        document.addEventListener('DOMContentLoaded', function () {
            const rows = document.querySelectorAll('.compare-table tbody tr');
            rows.forEach(row => {
                row.addEventListener('mouseenter', function () {
                    this.style.backgroundColor = '#f0f8ff';
                    this.style.transition = 'background-color 0.3s';
                });
                row.addEventListener('mouseleave', function () {
                    // Giữ màu nền ban đầu (xen kẽ)
                    const index = Array.from(this.parentNode.children).indexOf(this);
                    this.style.backgroundColor = index % 2 === 1 ? '#fafafa' : 'white';
                });
            });
        });
    </script>
</body>

</html>
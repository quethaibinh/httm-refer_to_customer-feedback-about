<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<footer>
    <div class="container">
        <div class="footer-columns" style="display: flex; justify-content: space-between; flex-wrap: wrap; gap: 30px;">
            <div class="footer-column" style="flex: 1; min-width: 200px;">
                <h3>Về chúng tôi</h3>
                <p>Hệ thống tham khảo phản hồi khách hàng giúp bạn đưa ra quyết định thông minh.</p>
            </div>

            <div class="footer-column" style="flex: 1; min-width: 200px;">
                <h3>Liên kết</h3>
                <ul class="footer-links">
                    <li><a href="${pageContext.request.contextPath}/member/home">Trang chủ</a></li>
                    <li><a href="${pageContext.request.contextPath}/member/books">Sách</a></li>
                    <li><a href="${pageContext.request.contextPath}/member/categories">Thể loại</a></li>
                    <li><a href="${pageContext.request.contextPath}/member/authors">Tác giả</a></li>
                    <li><a href="${pageContext.request.contextPath}/member/compare">So sánh</a></li>
                </ul>
            </div>

            <div class="footer-column" style="flex: 1; min-width: 200px;">
                <h3>Liên hệ</h3>
                <ul class="footer-links">
                    <li><i class="fas fa-map-marker-alt"></i> 96, Trần Phú, Hà Đông, Hà Nội</li>
                    <li><i class="fas fa-phone"></i> (+84) 888-888-8888</li>
                    <li><i class="fas fa-envelope"></i> taada@bookreview.com</li>
                </ul>
            </div>

            <div class="footer-column" style="flex: 1; min-width: 200px;">
                <h3>Theo dõi</h3>
                <div class="social-icons" style="display: flex; gap: 10px; margin-top: 20px;">
                    <a href="#"
                        style="display: flex; align-items: center; justify-content: center; width: 36px; height: 36px; background-color: rgba(255, 255, 255, 0.1); color: white; border-radius: 50%; transition: all 0.3s;">
                        <i class="fab fa-facebook-f"></i>
                    </a>
                    <a href="#"
                        style="display: flex; align-items: center; justify-content: center; width: 36px; height: 36px; background-color: rgba(255, 255, 255, 0.1); color: white; border-radius: 50%; transition: all 0.3s;">
                        <i class="fab fa-twitter"></i>
                    </a>
                    <a href="#"
                        style="display: flex; align-items: center; justify-content: center; width: 36px; height: 36px; background-color: rgba(255, 255, 255, 0.1); color: white; border-radius: 50%; transition: all 0.3s;">
                        <i class="fab fa-instagram"></i>
                    </a>
                    <a href="#"
                        style="display: flex; align-items: center; justify-content: center; width: 36px; height: 36px; background-color: rgba(255, 255, 255, 0.1); color: white; border-radius: 50%; transition: all 0.3s;">
                        <i class="fab fa-linkedin-in"></i>
                    </a>
                </div>
            </div>
        </div>

        <div class="copyright">
            &copy; <%= java.time.Year.now() %> Hệ thống đánh giá sách. Tất cả quyền được bảo lưu.
        </div>
    </div>
</footer>
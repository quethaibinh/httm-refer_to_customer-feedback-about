<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<header>
    <div class="container">
        <nav class="navbar">
            <a href="${pageContext.request.contextPath}/member/home" class="logo">
                <i class="fas fa-book-open"></i> BookReview
            </a>

            <form action="${pageContext.request.contextPath}/member/books/search" method="get" class="search-bar">
                <input type="text" name="keyword" placeholder="Tìm kiếm sách..." value="${param.keyword}" required>
                <button type="submit">
                    <i class="fas fa-search"></i>
                </button>
            </form>

            <ul class="nav-menu">
                <li><a href="${pageContext.request.contextPath}/member/home">Trang chủ</a></li>
                <li><a href="${pageContext.request.contextPath}/member/books">Sách</a></li>
                <li><a href="${pageContext.request.contextPath}/views/categories.jsp">Thể loại</a></li>
                <li><a href="${pageContext.request.contextPath}/views/authors.jsp">Tác giả</a></li>
                <li><a href="${pageContext.request.contextPath}/member/compare">So sánh</a></li>



                <!-- User -->
                <li class="user-dropdown">
                    <a href="javascript:void(0);" class="avatar-link">
                        <img src="${pageContext.request.contextPath}/assets/images/avatar.png" alt="Avatar"
                            style="width: 30px; height: 30px; border-radius: 50%; object-fit: cover;">
                        <i class="fas fa-chevron-down"></i>
                    </a>
                    <div class="user-dropdown-menu">
                        <a href="${pageContext.request.contextPath}/views/user/profile.jsp">
                            <i class="fas fa-user"></i> Hồ sơ
                        </a>
                        <a href="${pageContext.request.contextPath}/views/user/settings.jsp">
                            <i class="fas fa-cog"></i> Cài đặt
                        </a>
                        <a href="${pageContext.request.contextPath}/member/auth.jsp">
                            <i class="fas fa-sign-out-alt"></i> Đăng xuất
                        </a>
                    </div>
                </li>
            </ul>
        </nav>
    </div>
</header>
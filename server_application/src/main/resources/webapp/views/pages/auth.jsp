<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập/Đăng ký - Hệ thống đánh giá và review sách</title>

    <!-- Font & Icons -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap"
          rel="stylesheet">

    <!-- CSS -->
    <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
</head>

<body class="auth-page">

<!-- Header -->


<!-- Authentication Section -->
<section class="auth-container">
    <div class="card auth-card">
        <div class="auth-tabs">
            <div class="auth-tab active" data-form="login-form">Đăng nhập</div>
            <div class="auth-tab" data-form="register-form">Đăng ký</div>
        </div>

        <!-- Login Form -->
        <div class="auth-form" id="login-form">
            <div class="divider">
                <span>Đăng nhập bằng email</span>
            </div>

            <form onsubmit="login(event)">
                <div class="form-group">
                    <label for="login-email">Email</label>
                    <input type="email" id="login-email" name="username"
                           class="form-control" placeholder="Nhập email của bạn" required>
                </div>

                <div class="form-group">
                    <label for="login-password">Mật khẩu</label>
                    <input type="password" id="login-password" name="password"
                           class="form-control" placeholder="Nhập mật khẩu" required>
                </div>

                <div class="form-group">
                    <div class="d-flex justify-content-between">
                        <a href="<c:url value='/forgot-password.jsp'/>"
                           class="forgot-password">Quên mật khẩu?</a>
                    </div>
                </div>

                <div class="form-group">
                    <button type="submit" class="btn btn-primary" style="width: 100%;">Đăng nhập</button>
                </div>
            </form>
        </div>

        <!-- Register Form -->
        <div class="auth-form" id="register-form" style="display: none;">
            <div class="divider">
                <span>Đăng ký bằng email</span>
            </div>

            <form action="<c:url value='/member/register'/>" method="post">
                <div class="form-group">
                    <label for="register-name">Họ tên</label>
                    <input type="text" id="register-name" name="fullname"
                           class="form-control" placeholder="Nhập họ tên của bạn" required>
                </div>

                <div class="form-group">
                    <label for="register-email">Email</label>
                    <input type="email" id="register-email" name="email"
                           class="form-control" placeholder="Nhập email của bạn" required>
                </div>

                <div class="form-group">
                    <label for="register-password">Mật khẩu</label>
                    <input type="password" id="register-password" name="password"
                           class="form-control" placeholder="Nhập mật khẩu" required>
                </div>

                <div class="form-group">
                    <label for="register-confirm-password">Xác nhận mật khẩu</label>
                    <input type="password" id="register-confirm-password" name="confirmPassword"
                           class="form-control" placeholder="Nhập lại mật khẩu" required>
                </div>

                <div class="form-group">
                    <label>
                        <input type="checkbox" id="terms" required>
                        Tôi đồng ý với <a href="#">Điều khoản dịch vụ</a> và <a href="#">Chính sách bảo mật</a>
                    </label>
                </div>

                <div class="form-group">
                    <button type="submit" class="btn btn-primary" style="width: 100%;">Đăng ký</button>
                </div>
            </form>
        </div>
    </div>
</section>

<!-- Footer -->


<!-- JS -->
<script src="<c:url value='/assets/js/main.js'/>"></script>

<script>
async function login(event) {
    event.preventDefault();

    const email = document.getElementById("login-email").value;
    const password = document.getElementById("login-password").value;

    document.cookie = "jwt=; path=/; expires=Thu, 01 Jan 1970 00:00:00 UTC;";

    const res = await fetch("<c:url value='/member/login'/>", {
        method: "POST",
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: new URLSearchParams({ username: email, password: password })
    });

    if (res.ok) {
        const data = await res.json();
        const token = data.token;

        console.log("Response:", res);
        console.log("Data:", data);

        document.cookie = "jwt=" + encodeURIComponent(token) + "; path=/; max-age=" + (60 * 30);;

        setTimeout(() => {
          window.location.href = "<c:url value='/member/home'/>";
        }, 200);
    } else {
        alert("Đăng nhập thất bại!");
    }
}
</script>

</body>
</html>

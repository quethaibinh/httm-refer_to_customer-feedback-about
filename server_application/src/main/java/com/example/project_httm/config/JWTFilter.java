package com.example.project_httm.config;

import com.example.project_httm.service.MemberService;
import com.example.project_httm.util.JwtUtil;
import io.jsonwebtoken.ExpiredJwtException;
import io.jsonwebtoken.MalformedJwtException;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;

@Component
public class JWTFilter extends OncePerRequestFilter {

    @Autowired
    private JwtUtil jwtUtil;

    @Autowired
    private UserDetailsService userDetailsService;

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain) throws ServletException, IOException {

        String path = request.getServletPath();
        if(path.equals("/member/auth") || path.equals("/") || path.startsWith("/assets")){
            filterChain.doFilter(request, response);
            return;
        }

        try {
            String token = null;
            String username = null;

            // Lấy JWT từ Header nếu có
            String authHeader = request.getHeader("Authorization");
            if (authHeader != null && authHeader.startsWith("Bearer ")) {
                token = authHeader.substring(7);
            }

            // Nếu Header không có thì lấy từ Cookie
            if (token == null) {
                if (request.getCookies() != null) {
                    for (var cookie : request.getCookies()) {
                        if ("jwt".equals(cookie.getName())) {  // tên cookie set ở backend
                            token = URLDecoder.decode(cookie.getValue(), StandardCharsets.UTF_8);
                            break;
                        }
                    }
                }
            }

            // Nếu có token thì validate
            if (token != null && !token.trim().isEmpty()) {
                username = jwtUtil.extractUserName(token);

                if (username != null && SecurityContextHolder.getContext().getAuthentication() == null) {
                    UserDetails userDetails = userDetailsService.loadUserByUsername(username);

                    if (jwtUtil.validateToken(token, userDetails)) {
                        UsernamePasswordAuthenticationToken authentication =
                                new UsernamePasswordAuthenticationToken(
                                        userDetails, null, userDetails.getAuthorities());
                        SecurityContextHolder.getContext().setAuthentication(authentication);
                    } else {
                        throw new RuntimeException("Invalid JWT Token");
                    }
                }
            }

            filterChain.doFilter(request, response);

        } catch (ExpiredJwtException e) { // Token hết hạn
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.setContentType("application/json");
            response.getWriter().write("{\"error\": \"Token đã hết hạn\"}");

        } catch (MalformedJwtException e) { // Token sai hoặc bị chỉnh sửa
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.setContentType("application/json");
            response.getWriter().write("{\"error\": \"Token không hợp lệ\"}");

        } catch (UsernameNotFoundException e) { // Không tìm thấy user
            response.setStatus(HttpServletResponse.SC_FORBIDDEN);
            response.setContentType("application/json");
            response.getWriter().write("{\"error\": \"Tài khoản không hợp lệ\"}");

        } catch (Exception e) { // Các lỗi khác
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.setContentType("application/json");
            response.getWriter().write("{\"error\": \"Lỗi hệ thống: " + e.getMessage() + "\"}");
        }
    }

}

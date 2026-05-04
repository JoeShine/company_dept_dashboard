package com.dept.dashboard.controller;

import com.dept.dashboard.common.Result;
import com.dept.dashboard.dto.LoginRequest;
import com.dept.dashboard.dto.LoginResponse;
import com.dept.dashboard.service.AuthService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

/**
 * 认证控制器
 * <p>
 * 提供登录接口，返回JWT Token
 * </p>
 */
@Tag(name = "01-认证管理", description = "用户登录认证相关接口")
@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthService authService;

    /**
     * 用户登录
     * <p>
     * 接口标准：
     * - 请求方式: POST
     * - 请求路径: /api/auth/login
     * - 请求参数: {username, password}
     * - 响应格式: {code:200, message:"success", data:{token, userId, username, ...}, timestamp}
     * </p>
     */
    @Operation(summary = "用户登录", description = "通过用户名密码获取JWT Token")
    @PostMapping("/login")
    public Result<LoginResponse> login(@Valid @RequestBody LoginRequest request) {
        LoginResponse response = authService.login(request);
        return Result.success(response);
    }
}

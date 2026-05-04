package com.dept.dashboard.service;

import com.dept.dashboard.dto.LoginRequest;
import com.dept.dashboard.dto.LoginResponse;

/**
 * 认证服务接口
 */
public interface AuthService {

    /**
     * 用户登录
     * @param request 登录请求
     * @return 登录响应（含Token和用户信息）
     */
    LoginResponse login(LoginRequest request);
}

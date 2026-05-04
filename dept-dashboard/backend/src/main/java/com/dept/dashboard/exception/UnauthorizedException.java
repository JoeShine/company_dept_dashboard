package com.dept.dashboard.exception;

/**
 * 未认证异常
 * <p>
 * Token无效或过期时抛出
 * </p>
 */
public class UnauthorizedException extends RuntimeException {

    public UnauthorizedException(String message) {
        super(message);
    }

    public UnauthorizedException() {
        super("未认证，请先登录");
    }
}

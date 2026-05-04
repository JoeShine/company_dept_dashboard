package com.dept.dashboard.common;

import lombok.Getter;

/**
 * 响应状态码枚举
 * <p>
 * 遵循 HTTP 状态码规范，扩展业务状态码以 1xxx 开头
 * </p>
 */
@Getter
public enum ResultCode {

    // ===== 成功 =====
    SUCCESS(200, "操作成功"),

    // ===== 客户端错误 4xx =====
    BAD_REQUEST(400, "请求参数错误"),
    UNAUTHORIZED(401, "未认证，请先登录"),
    FORBIDDEN(403, "无权限访问"),
    NOT_FOUND(404, "请求资源不存在"),
    METHOD_NOT_ALLOWED(405, "请求方法不允许"),
    CONFLICT(409, "资源冲突"),

    // ===== 业务错误 1xxx =====
    BUSINESS_ERROR(1000, "业务处理失败"),
    USER_NOT_FOUND(1001, "用户不存在"),
    PASSWORD_ERROR(1002, "密码错误"),
    TOKEN_EXPIRED(1003, "Token已过期"),
    TOKEN_INVALID(1004, "Token无效"),
    DUPLICATE_DATA(1005, "数据重复"),
    DATA_NOT_FOUND(1006, "数据不存在"),

    // ===== 服务器错误 5xx =====
    INTERNAL_ERROR(500, "服务器内部错误"),
    SERVICE_UNAVAILABLE(503, "服务暂不可用");

    /** 状态码 */
    private final int code;

    /** 状态消息 */
    private final String message;

    ResultCode(int code, String message) {
        this.code = code;
        this.message = message;
    }
}

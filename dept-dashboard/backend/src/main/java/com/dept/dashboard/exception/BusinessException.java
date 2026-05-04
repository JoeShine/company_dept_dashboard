package com.dept.dashboard.exception;

import com.dept.dashboard.common.ResultCode;
import lombok.Getter;

/**
 * 业务异常
 * <p>
 * 用于业务逻辑校验失败时抛出，由全局异常处理器统一捕获返回
 * </p>
 */
@Getter
public class BusinessException extends RuntimeException {

    private final int code;

    public BusinessException(ResultCode resultCode) {
        super(resultCode.getMessage());
        this.code = resultCode.getCode();
    }

    public BusinessException(int code, String message) {
        super(message);
        this.code = code;
    }

    public BusinessException(String message) {
        super(message);
        this.code = ResultCode.BUSINESS_ERROR.getCode();
    }
}

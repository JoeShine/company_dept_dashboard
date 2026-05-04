package com.dept.dashboard.common;

/**
 * 系统常量定义
 */
public final class Constants {

    private Constants() {}

    // ===== 认证相关 =====
    /** Token 前缀 */
    public static final String TOKEN_PREFIX = "Bearer ";
    /** Token 请求头 */
    public static final String TOKEN_HEADER = "Authorization";
    /** Redis Token 前缀 */
    public static final String REDIS_TOKEN_PREFIX = "dept:dashboard:token:";
    /** Redis 用户信息前缀 */
    public static final String REDIS_USER_PREFIX = "dept:dashboard:user:";

    // ===== 完成状态枚举值 =====
    /** 完成状态 - 已完成 */
    public static final String STATUS_COMPLETED = "已完成";
    /** 完成状态 - 进行中 */
    public static final String STATUS_IN_PROGRESS = "进行中";
    /** 完成状态 - 超期未完 */
    public static final String STATUS_OVERDUE = "超期未完";
    /** 完成状态 - 待执行 */
    public static final String STATUS_PENDING = "待执行";
    /** 完成状态 - 未开始 */
    public static final String STATUS_NOT_STARTED = "未开始";
    /** 完成状态 - 暂停 */
    public static final String STATUS_PAUSED = "暂停";
    /** 完成状态 - 待处理 */
    public static final String STATUS_TODO = "待处理";

    // ===== 优先级枚举值 =====
    public static final String PRIORITY_HIGH = "高";
    public static final String PRIORITY_MEDIUM = "中";
    public static final String PRIORITY_LOW = "低";

    // ===== 数据来源枚举值 =====
    public static final String SOURCE_MANUAL = "手工填报";
    public static final String SOURCE_SYSTEM = "系统抽取";
    public static final String SOURCE_SYNC = "同步";

    // ===== 其他 =====
    /** 默认分页大小 */
    public static final int DEFAULT_PAGE_SIZE = 20;
    /** 最大分页大小 */
    public static final int MAX_PAGE_SIZE = 100;
}

package com.dept.dashboard.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 看板标记表 实体类
 * <p>
 * 对应数据库表: t_dashboard_mark
 * </p>
 */
@Data
@TableName("t_dashboard_mark")
public class DashboardMark implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long markId;

    /** 标记类型（枚举：进入部门看板/进入公司例会看板） */
    private String markType;

    /** 内容来源 */
    private String contentSource;

    /** 内容ID */
    private String contentId;

    /** 内容类型（枚举：KPI/项目/流程/固投/开发/例行/督办/待办） */
    private String contentType;

    /** 标记人 */
    private String marker;

    /** 标记时间 */
    private LocalDateTime markTime;

    /** 标记原因 */
    private String markReason;

    /** 展示方式（枚举：指标卡片/进度条/图表/列表） */
    private String displayMethod;

    /** 是否有效 */
    private String isValid;

    /** 取消人 */
    private String canceller;

    /** 取消时间 */
    private LocalDateTime cancelTime;

    /** 取消原因 */
    private String cancelReason;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}

package com.dept.dashboard.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 流程绩效表 实体类
 * <p>
 * 对应数据库表: t_process_performance
 * 用途: 各系统流程节点处理效率统计
 * 数据来源: ETL从各系统日志自动采集
 * </p>
 */
@Data
@TableName("t_process_performance")
public class ProcessPerformance implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long processId;

    /** 流程类型 */
    private String processType;

    /** 节点名称 */
    private String nodeName;

    /** 节点类型（枚举：审批/会签/抄送/条件判断） */
    private String nodeType;

    /** 处理人 */
    private String handler;

    /** 处理部门 */
    private String handlerDept;

    /** 到达时间 */
    private LocalDateTime arriveTime;

    /** 开始处理时间 */
    private LocalDateTime startHandleTime;

    /** 完成时间 */
    private LocalDateTime completionTime;

    /** 耗时（小时） */
    private BigDecimal durationHours;

    /** 处理结果（枚举：通过/驳回/转交/退回） */
    private String handleResult;

    /** 处理意见 */
    private String handleOpinion;

    /** 是否超时 */
    private String isOverdue;

    /** 超时时长（小时） */
    private BigDecimal overdueHours;

    /** 系统来源 */
    private String systemSource;

    /** 采集时间 */
    private LocalDateTime collectTime;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;
}

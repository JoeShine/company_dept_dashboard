package com.dept.dashboard.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 开发任务信息表 实体类
 * <p>
 * 对应数据库表: t_dev_task
 * 用途: 存储信息化需求、Bug修复等开发任务
 * 数据来源: 手工填报(30%)/IT运维系统(40%)/Bug反馈系统(30%)
 * </p>
 */
@Data
@TableName("t_dev_task")
public class DevTask implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long taskId;

    /** 来源编号 */
    private String sourceCode;

    /** 申请部门 */
    private String applyDept;

    /** 申请人 */
    private String applicant;

    /** 需求名称 */
    private String requirementName;

    /** 需求内容 */
    private String requirementContent;

    /** 需求类型（枚举：新功能开发/功能优化/Bug修复/系统维护） */
    private String requirementType;

    /** 信息化分析意见 */
    private String analysisOpinion;

    /** 需求状态（枚举：需求池/分析中/开发中/测试中/已上线/已关闭） */
    private String requirementStatus;

    /** 开发状态（枚举：未开始/进行中/已完成/暂停） */
    private String devStatus;

    /** 涉及系统 */
    private String involvedSystem;

    /** 开发责任人 */
    private String responsiblePerson;

    /** 计划完成时间 */
    private LocalDate planCompletionTime;

    /** 预估工时（人时） */
    private BigDecimal estimatedHours;

    /** 实际工时（人时） */
    private BigDecimal actualHours;

    /** 优先级（枚举：高/中/低） */
    private String priority;

    /** 当前任务 */
    private String currentTask;

    /** 任务节点 */
    private String taskNode;

    /** 是否部门管控项（枚举：是/否） */
    private String isDeptControl;

    /** 进展说明 */
    private String progressDesc;

    /** 数据来源（枚举：手工填报/IT运维系统同步/Bug反馈系统同步） */
    private String dataSource;

    /** 实际完成时间 */
    private LocalDate actualCompletionTime;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;

    /** 同步时间 */
    private LocalDateTime syncTime;
}

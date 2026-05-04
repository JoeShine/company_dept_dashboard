package com.dept.dashboard.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 督办事项表 实体类
 * <p>
 * 对应数据库表: t_supervision_task
 * 用途: 存储从公司督办看板同步的督办事项
 * 数据来源: 公司督办看板API自动同步（非手工填报）
 * </p>
 */
@Data
@TableName("t_supervision_task")
public class SupervisionTask implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long supervisionId;

    /** 督办编号（格式DB-YYYYMMDD-XXX） */
    private String supervisionCode;

    /** 督办来源（枚举：党委会总办会/月例会/周例会/第一议题） */
    private String supervisionSource;

    /** 督办行动项 */
    private String supervisionAction;

    /** 贯彻落实工作措施 */
    private String implementationMeasures;

    /** 要求完成时间 */
    private LocalDate requiredCompletionTime;

    /** 责任部门 */
    private String responsibleDept;

    /** 具体责任人 */
    private String responsibleLeader;

    /** 执行责任人 */
    private String responsiblePerson;

    /** 输出物/交付物 */
    private String deliverable;

    /** 督办状态（枚举：进行中/已完成/超期未完） */
    private String supervisionStatus;

    /** 完成情况 */
    private String completionStatus;

    /** 截止目前完成工作 */
    private String currentProgress;

    /** 实际完成时间 */
    private LocalDate actualCompletionTime;

    /** 风险 */
    private String risk;

    /** 应对措施 */
    private String countermeasure;

    /** 预计完成时间 */
    private LocalDate estimatedCompletionTime;

    /** 备注 */
    private String remark;

    /** 数据来源（固定为公司督办看板同步） */
    private String dataSource;

    /** 同步时间 */
    private LocalDateTime syncTime;

    /** 反馈状态（枚举：已反馈/待反馈/待审核） */
    private String feedbackStatus;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}

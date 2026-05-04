package com.dept.dashboard.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 例会数据采集表 实体类
 * <p>
 * 对应数据库表: t_meeting_task
 * 用途: 存储例会KPI、部门计划等任务数据
 * 数据来源: 系统自动抽取(70%) + 手工填报(30%)
 * </p>
 */
@Data
@TableName("t_meeting_task")
public class MeetingTask implements Serializable {

    private static final long serialVersionUID = 1L;

    /** 任务唯一标识（主键，由序列生成） */
    @TableId(type = IdType.AUTO)
    private Long taskId;

    /** 任务编号（业务编码，如TASK-20250501-001） */
    private String taskCode;

    /** KPI来源类型（枚举：承接督办/周例会/月例会/年度计划） */
    private String taskSourceKpi;

    /** 详细来源说明 */
    private String taskSource;

    /** 任务名称 */
    private String taskName;

    /** 任务目标 */
    private String taskTarget;

    /** 要求完成时间 */
    private LocalDate requiredCompletionTime;

    /** 完成状态（枚举：已完成/进行中/超期未完/节点未到） */
    private String completionStatus;

    /** 截止目前完成工作 */
    private String currentProgress;

    /** 超期原因 */
    private String overdueReason;

    /** 交付物 */
    private String deliverable;

    /** 风险 */
    private String risk;

    /** 应对措施 */
    private String countermeasure;

    /** 预计完成时间 */
    private LocalDate estimatedCompletionTime;

    /** 科室 */
    private String departmentSection;

    /** 责任人 */
    private String responsiblePerson;

    /** 责任部门 */
    private String responsibleDept;

    /** 责任领导 */
    private String responsibleLeader;

    /** 任务类别（枚举：承接督办/部门任务/年度计划） */
    private String taskCategory;

    /** 是否例会重点说明（枚举：是/否） */
    private String isKeyItem;

    /** 填报人 */
    private String reporter;

    /** 顺序号 */
    private Integer sortOrder;

    /** 数据来源（枚举：系统抽取/手工填报） */
    private String dataSource;

    /** 同步时间 */
    private LocalDateTime syncTime;

    /** 创建时间 */
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    /** 更新时间 */
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}

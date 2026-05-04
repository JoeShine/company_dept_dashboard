package com.dept.dashboard.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 例行工作信息表 实体类
 * <p>
 * 对应数据库表: t_routine_work
 * 用途: 存储年度例行工作定义，按周期类型和频率拆分到全年
 * </p>
 */
@Data
@TableName("t_routine_work")
public class RoutineWork implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long workId;

    /** 编号（格式LX-XXX-YYYY） */
    private String workCode;

    /** 科室 */
    private String departmentSection;

    /** 工作内容 */
    private String workName;

    /** 行动项 */
    private String actionItem;

    /** 成果交付物 */
    private String deliverable;

    /** 周期类型（枚举：日/周/月/季/半年/年） */
    private String cycleType;

    /** 发生频率 */
    private String frequency;

    /** 时间节点 */
    private LocalDate timeNode;

    /** 完成状态（枚举：待执行/进行中/已完成/逾期） */
    private String completionStatus;

    /** 实际完成时间 */
    private LocalDate actualCompletionTime;

    /** 具体责任人 */
    private String responsiblePerson;

    /** 配合人 */
    private String assistant;

    /** 年度规划时间 */
    private String annualPlan;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}

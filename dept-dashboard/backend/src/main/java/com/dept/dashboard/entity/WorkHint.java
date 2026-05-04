package com.dept.dashboard.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 工作提示表 实体类
 * <p>
 * 对应数据库表: t_work_hint
 * </p>
 */
@Data
@TableName("t_work_hint")
public class WorkHint implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long hintId;

    /** 工作任务 */
    private String workTask;

    /** 提示内容 */
    private String hintContent;

    /** 时间要求 */
    private String timeRequirement;

    /** 责任部门 */
    private String responsibleDept;

    /** 状态 */
    private String status;

    /** 填报人 */
    private String reporter;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}

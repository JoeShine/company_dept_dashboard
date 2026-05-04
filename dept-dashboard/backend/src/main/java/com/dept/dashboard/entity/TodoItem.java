package com.dept.dashboard.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 待办事项表 实体类
 * <p>
 * 对应数据库表: t_todo_item
 * 用途: 各系统待办汇聚
 * </p>
 */
@Data
@TableName("t_todo_item")
public class TodoItem implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long todoId;

    /** 待办来源（枚举：OA/督办/例会/IT运维/Bug反馈/固投/开发） */
    private String todoSource;

    /** 原系统编号 */
    private String todoCode;

    /** 待办标题 */
    private String todoTitle;

    /** 待办类型（枚举：审批/督办/任务/Bug/项目节点） */
    private String todoType;

    /** 责任人 */
    private String responsiblePerson;

    /** 责任部门 */
    private String responsibleDept;

    /** 截止时间 */
    private LocalDateTime deadline;

    /** 待办状态（枚举：待处理/进行中/已完成/超期） */
    private String todoStatus;

    /** 是否已标记进入部门看板 */
    private String isMarkedForDashboard;

    /** 标记原因 */
    private String markReason;

    /** 标记时间 */
    private LocalDateTime markTime;

    /** 标记操作人 */
    private String marker;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}

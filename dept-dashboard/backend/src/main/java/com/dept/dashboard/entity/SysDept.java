package com.dept.dashboard.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 部门表 实体类
 * <p>
 * 对应数据库表: t_department
 * </p>
 */
@Data
@TableName("t_department")
public class SysDept implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long deptId;

    /** 部门名称 */
    private String deptName;

    /** 部门编码 */
    private String deptCode;

    /** 上级部门ID */
    private Long parentDeptId;

    /** 部门负责人ID */
    private Long leaderId;

    /** 下属科室列表（逗号分隔） */
    private String sectionList;

    /** 排序号 */
    private Integer sortOrder;

    /** 状态（枚举：正常/停用） */
    private String status;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}

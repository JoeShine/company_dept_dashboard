package com.dept.dashboard.dto;

import lombok.Data;

import java.math.BigDecimal;

/**
 * 看板首页KPI数据VO
 */
@Data
public class DashboardKpiVO {

    /** 开发任务总数 */
    private Integer totalTasks;

    /** 已完成任务数 */
    private Integer completedTasks;

    /** 进行中任务数 */
    private Integer inProgressTasks;

    /** 逾期任务数 */
    private Integer overdueTasks;

    /** 本月例会数 */
    private Integer meetingCount;

    /** 督办事项数 */
    private Integer supervisionCount;

    /** 流程效率(%) */
    private BigDecimal processEfficiency;

    /** 待办事项数 */
    private Integer todoCount;
}

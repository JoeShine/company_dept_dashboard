package com.dept.dashboard.service;

import com.dept.dashboard.dto.AlertVO;
import com.dept.dashboard.dto.DashboardKpiVO;
import com.dept.dashboard.dto.MonthlyTrendVO;

import java.util.List;
import java.util.Map;

/**
 * 部门看板服务接口
 */
public interface DashboardService {

    /** 获取KPI概览数据 */
    DashboardKpiVO getKpiData(Long deptId);

    /** 获取月度趋势数据 */
    MonthlyTrendVO getMonthlyTrend(Long deptId);

    /** 获取任务状态分布 */
    List<Map<String, Object>> getTaskStatusDist(Long deptId);

    /** 获取工作量分布 */
    List<Map<String, Object>> getWorkloadDist(Long deptId);

    /** 获取预警信息列表 */
    List<AlertVO> getAlerts(Long deptId);
}

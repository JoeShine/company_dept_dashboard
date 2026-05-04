package com.dept.dashboard.controller;

import com.dept.dashboard.common.Result;
import com.dept.dashboard.dto.AlertVO;
import com.dept.dashboard.dto.DashboardKpiVO;
import com.dept.dashboard.dto.MonthlyTrendVO;
import com.dept.dashboard.service.DashboardService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * 部门看板控制器
 * <p>
 * 提供看板首页所有数据接口：KPI卡片、月度趋势、任务分布、预警信息
 * </p>
 */
@Tag(name = "02-部门看板", description = "部门看板首页数据展示接口")
@RestController
@RequestMapping("/api/dashboard")
@RequiredArgsConstructor
public class DashboardController {

    private final DashboardService dashboardService;

    /** 获取KPI概览数据 */
    @Operation(summary = "获取KPI概览", description = "返回看板首页8个KPI卡片数据")
    @GetMapping("/kpi")
    public Result<DashboardKpiVO> getKpiData(@RequestParam(defaultValue = "1") Long deptId) {
        return Result.success(dashboardService.getKpiData(deptId));
    }

    /** 获取月度趋势 */
    @Operation(summary = "获取月度趋势", description = "返回近12个月任务创建/完成/逾期趋势")
    @GetMapping("/monthly-trend")
    public Result<MonthlyTrendVO> getMonthlyTrend(@RequestParam(defaultValue = "1") Long deptId) {
        return Result.success(dashboardService.getMonthlyTrend(deptId));
    }

    /** 获取任务状态分布 */
    @Operation(summary = "获取任务状态分布", description = "按开发状态统计任务数量")
    @GetMapping("/task-status-dist")
    public Result<List<Map<String, Object>>> getTaskStatusDist(@RequestParam(defaultValue = "1") Long deptId) {
        return Result.success(dashboardService.getTaskStatusDist(deptId));
    }

    /** 获取工作量分布 */
    @Operation(summary = "获取工作量分布", description = "按系统统计任务数量分布")
    @GetMapping("/workload-dist")
    public Result<List<Map<String, Object>>> getWorkloadDist(@RequestParam(defaultValue = "1") Long deptId) {
        return Result.success(dashboardService.getWorkloadDist(deptId));
    }

    /** 获取预警信息 */
    @Operation(summary = "获取预警信息", description = "返回逾期任务、督办超期等预警列表")
    @GetMapping("/alerts")
    public Result<List<AlertVO>> getAlerts(@RequestParam(defaultValue = "1") Long deptId) {
        return Result.success(dashboardService.getAlerts(deptId));
    }
}

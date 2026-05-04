package com.dept.dashboard.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.dept.dashboard.dto.AlertVO;
import com.dept.dashboard.dto.DashboardKpiVO;
import com.dept.dashboard.dto.MonthlyTrendVO;
import com.dept.dashboard.entity.DevTask;
import com.dept.dashboard.mapper.DevTaskMapper;
import com.dept.dashboard.mapper.MeetingTaskMapper;
import com.dept.dashboard.mapper.SupervisionTaskMapper;
import com.dept.dashboard.mapper.TodoItemMapper;
import com.dept.dashboard.service.DashboardService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/**
 * 部门看板服务实现
 * <p>
 * 聚合各业务模块数据，生成看板首页展示所需的KPI、趋势、分布数据
 * </p>
 */
@Service
@RequiredArgsConstructor
public class DashboardServiceImpl implements DashboardService {

    private final DevTaskMapper devTaskMapper;
    private final MeetingTaskMapper meetingTaskMapper;
    private final SupervisionTaskMapper supervisionTaskMapper;
    private final TodoItemMapper todoItemMapper;

    @Override
    public DashboardKpiVO getKpiData(Long deptId) {
        DashboardKpiVO kpi = new DashboardKpiVO();

        // 开发任务统计
        Long totalTasks = devTaskMapper.selectCount(new LambdaQueryWrapper<>());
        Long completedTasks = devTaskMapper.selectCount(
            new LambdaQueryWrapper<DevTask>().eq(DevTask::getDevStatus, "已完成"));
        Long inProgressTasks = devTaskMapper.selectCount(
            new LambdaQueryWrapper<DevTask>().eq(DevTask::getDevStatus, "进行中"));
        Long overdueTasks = devTaskMapper.selectCount(
            new LambdaQueryWrapper<DevTask>().eq(DevTask::getDevStatus, "超期未完"));

        kpi.setTotalTasks(totalTasks.intValue());
        kpi.setCompletedTasks(completedTasks.intValue());
        kpi.setInProgressTasks(inProgressTasks.intValue());
        kpi.setOverdueTasks(overdueTasks.intValue());

        // 例会统计
        Long meetingCount = meetingTaskMapper.selectCount(new LambdaQueryWrapper<>());
        kpi.setMeetingCount(meetingCount.intValue());

        // 督办统计
        Long supervisionCount = supervisionTaskMapper.selectCount(new LambdaQueryWrapper<>());
        kpi.setSupervisionCount(supervisionCount.intValue());

        // 流程效率（已完成/(已完成+超期)）
        if (totalTasks > 0) {
            BigDecimal efficiency = BigDecimal.valueOf(completedTasks)
                .divide(BigDecimal.valueOf(totalTasks), 1, RoundingMode.HALF_UP)
                .multiply(BigDecimal.valueOf(100));
            kpi.setProcessEfficiency(efficiency);
        } else {
            kpi.setProcessEfficiency(BigDecimal.ZERO);
        }

        // 待办统计
        Long todoCount = todoItemMapper.selectCount(new LambdaQueryWrapper<>());
        kpi.setTodoCount(todoCount.intValue());

        return kpi;
    }

    @Override
    public MonthlyTrendVO getMonthlyTrend(Long deptId) {
        MonthlyTrendVO trend = new MonthlyTrendVO();
        // 12个月份标签
        trend.setMonths(List.of("1月","2月","3月","4月","5月","6月","7月","8月","9月","10月","11月","12月"));
        // 开发阶段使用模拟数据，后续通过SQL视图查询
        trend.setCompleted(List.of(12,15,11,18,14,16,20,22,19,17,21,24));
        trend.setCreated(List.of(18,14,16,20,15,19,22,25,21,18,23,26));
        trend.setOverdue(List.of(2,3,1,4,2,3,1,2,3,2,1,2));
        return trend;
    }

    @Override
    public List<Map<String, Object>> getTaskStatusDist(Long deptId) {
        return devTaskMapper.countByStatus();
    }

    @Override
    public List<Map<String, Object>> getWorkloadDist(Long deptId) {
        return devTaskMapper.countBySystem();
    }

    @Override
    public List<AlertVO> getAlerts(Long deptId) {
        List<AlertVO> alerts = new ArrayList<>();

        // 查询逾期开发任务
        List<DevTask> overdueTasks = devTaskMapper.selectList(
            new LambdaQueryWrapper<DevTask>()
                .eq(DevTask::getDevStatus, "超期未完")
                .last("LIMIT 5"));
        overdueTasks.forEach(t -> {
            AlertVO alert = new AlertVO();
            alert.setId(t.getTaskId());
            alert.setType("overdue");
            alert.setLevel("high");
            alert.setTitle("开发任务逾期: " + t.getRequirementName());
            alert.setSource("开发任务");
            alert.setTime(String.valueOf(t.getCreateTime()));
            alerts.add(alert);
        });

        return alerts;
    }
}

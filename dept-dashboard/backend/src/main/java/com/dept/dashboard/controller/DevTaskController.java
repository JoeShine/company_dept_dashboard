package com.dept.dashboard.controller;

import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.common.Result;
import com.dept.dashboard.entity.DevTask;
import com.dept.dashboard.service.DevTaskService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * 开发任务控制器
 * <p>
 * 提供开发任务的CRUD接口和统计接口
 * </p>
 */
@Tag(name = "03-开发任务", description = "开发任务一本账管理接口")
@RestController
@RequestMapping("/api/dev-task")
@RequiredArgsConstructor
public class DevTaskController {

    private final DevTaskService devTaskService;

    /** 分页查询开发任务 */
    @Operation(summary = "分页查询", description = "支持关键字搜索、状态和优先级过滤")
    @GetMapping("/list")
    public Result<PageResult<DevTask>> list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String status,
            @RequestParam(required = false) String priority) {
        return Result.success(devTaskService.pageList(page, size, keyword, status, priority));
    }

    /** 根据ID查询 */
    @Operation(summary = "详情查询", description = "根据任务ID获取详情")
    @GetMapping("/{id}")
    public Result<DevTask> getById(@PathVariable Long id) {
        return Result.success(devTaskService.getById(id));
    }

    /** 新增开发任务 */
    @Operation(summary = "新增", description = "创建新的开发任务")
    @PostMapping
    public Result<Boolean> create(@RequestBody DevTask devTask) {
        return Result.success(devTaskService.create(devTask));
    }

    /** 更新开发任务 */
    @Operation(summary = "更新", description = "更新开发任务信息")
    @PutMapping
    public Result<Boolean> update(@RequestBody DevTask devTask) {
        return Result.success(devTaskService.update(devTask));
    }

    /** 删除开发任务 */
    @Operation(summary = "删除", description = "根据ID删除开发任务")
    @DeleteMapping("/{id}")
    public Result<Boolean> delete(@PathVariable Long id) {
        return Result.success(devTaskService.delete(id));
    }

    /** 按状态统计 */
    @Operation(summary = "按状态统计", description = "统计各状态的任务数量")
    @GetMapping("/stats/status")
    public Result<List<Map<String, Object>>> statsByStatus() {
        return Result.success(devTaskService.getStatsByStatus());
    }

    /** 按优先级统计 */
    @Operation(summary = "按优先级统计", description = "统计各优先级的任务数量")
    @GetMapping("/stats/priority")
    public Result<List<Map<String, Object>>> statsByPriority() {
        return Result.success(devTaskService.getStatsByPriority());
    }

    /** 按系统统计 */
    @Operation(summary = "按系统统计", description = "统计各系统的任务数量")
    @GetMapping("/stats/system")
    public Result<List<Map<String, Object>>> statsBySystem() {
        return Result.success(devTaskService.getStatsBySystem());
    }
}

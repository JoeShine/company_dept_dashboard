package com.dept.dashboard.controller;

import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.common.Result;
import com.dept.dashboard.entity.RoutineWork;
import com.dept.dashboard.service.RoutineService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

/**
 * 例行工作控制器
 */
@Tag(name = "07-例行工作", description = "例行工作管理接口")
@RestController
@RequestMapping("/api/routine")
@RequiredArgsConstructor
public class RoutineController {

    private final RoutineService routineService;

    @Operation(summary = "分页查询")
    @GetMapping("/list")
    public Result<PageResult<RoutineWork>> list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String status) {
        return Result.success(routineService.pageList(page, size, keyword, status));
    }

    @Operation(summary = "详情查询")
    @GetMapping("/{id}")
    public Result<RoutineWork> getById(@PathVariable Long id) {
        return Result.success(routineService.getById(id));
    }

    @Operation(summary = "新增例行工作")
    @PostMapping
    public Result<Boolean> create(@RequestBody RoutineWork routineWork) {
        return Result.success(routineService.create(routineWork));
    }

    @Operation(summary = "更新例行工作")
    @PutMapping
    public Result<Boolean> update(@RequestBody RoutineWork routineWork) {
        return Result.success(routineService.update(routineWork));
    }
}

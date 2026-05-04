package com.dept.dashboard.controller;

import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.common.Result;
import com.dept.dashboard.entity.SupervisionTask;
import com.dept.dashboard.service.SupervisionService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

/**
 * 督办事项控制器
 * <p>
 * 注意：督办数据来源于公司督办看板同步，不提供手工新增接口
 * </p>
 */
@Tag(name = "05-督办事项", description = "督办事项查询与状态更新接口")
@RestController
@RequestMapping("/api/supervision")
@RequiredArgsConstructor
public class SupervisionController {

    private final SupervisionService supervisionService;

    @Operation(summary = "分页查询")
    @GetMapping("/list")
    public Result<PageResult<SupervisionTask>> list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String status) {
        return Result.success(supervisionService.pageList(page, size, keyword, status));
    }

    @Operation(summary = "详情查询")
    @GetMapping("/{id}")
    public Result<SupervisionTask> getById(@PathVariable Long id) {
        return Result.success(supervisionService.getById(id));
    }

    @Operation(summary = "更新督办状态", description = "更新督办事项的进度或状态")
    @PutMapping
    public Result<Boolean> update(@RequestBody SupervisionTask supervisionTask) {
        return Result.success(supervisionService.update(supervisionTask));
    }
}

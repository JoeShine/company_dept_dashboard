package com.dept.dashboard.controller;

import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.common.Result;
import com.dept.dashboard.entity.TodoItem;
import com.dept.dashboard.service.TodoService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

/**
 * 待办事项控制器
 */
@Tag(name = "08-待办中心", description = "待办事项汇聚与管理接口")
@RestController
@RequestMapping("/api/todo")
@RequiredArgsConstructor
public class TodoController {

    private final TodoService todoService;

    @Operation(summary = "分页查询")
    @GetMapping("/list")
    public Result<PageResult<TodoItem>> list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String status,
            @RequestParam(required = false) String type) {
        return Result.success(todoService.pageList(page, size, keyword, status, type));
    }

    @Operation(summary = "详情查询")
    @GetMapping("/{id}")
    public Result<TodoItem> getById(@PathVariable Long id) {
        return Result.success(todoService.getById(id));
    }

    @Operation(summary = "标记进入看板", description = "将待办事项标记为显示在部门看板")
    @PutMapping("/{id}/mark")
    public Result<Boolean> markForDashboard(
            @PathVariable Long id,
            @RequestParam String reason,
            @RequestParam String marker) {
        return Result.success(todoService.markForDashboard(id, reason, marker));
    }
}

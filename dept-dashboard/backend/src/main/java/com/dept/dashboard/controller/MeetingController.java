package com.dept.dashboard.controller;

import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.common.Result;
import com.dept.dashboard.entity.MeetingTask;
import com.dept.dashboard.service.MeetingService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

/**
 * 例会数据控制器
 */
@Tag(name = "04-例会数据", description = "公司例会数据采集与查询接口")
@RestController
@RequestMapping("/api/meeting")
@RequiredArgsConstructor
public class MeetingController {

    private final MeetingService meetingService;

    @Operation(summary = "分页查询")
    @GetMapping("/list")
    public Result<PageResult<MeetingTask>> list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String status) {
        return Result.success(meetingService.pageList(page, size, keyword, status));
    }

    @Operation(summary = "详情查询")
    @GetMapping("/{id}")
    public Result<MeetingTask> getById(@PathVariable Long id) {
        return Result.success(meetingService.getById(id));
    }

    @Operation(summary = "新增例会数据")
    @PostMapping
    public Result<Boolean> create(@RequestBody MeetingTask meetingTask) {
        return Result.success(meetingService.create(meetingTask));
    }

    @Operation(summary = "更新例会数据")
    @PutMapping
    public Result<Boolean> update(@RequestBody MeetingTask meetingTask) {
        return Result.success(meetingService.update(meetingTask));
    }

    @Operation(summary = "删除例会数据")
    @DeleteMapping("/{id}")
    public Result<Boolean> delete(@PathVariable Long id) {
        return Result.success(meetingService.delete(id));
    }
}

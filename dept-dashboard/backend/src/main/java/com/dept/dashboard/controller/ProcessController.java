package com.dept.dashboard.controller;

import com.dept.dashboard.common.Result;
import com.dept.dashboard.service.ProcessService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * 流程绩效控制器
 */
@Tag(name = "06-流程绩效", description = "流程绩效统计分析接口")
@RestController
@RequestMapping("/api/process")
@RequiredArgsConstructor
public class ProcessController {

    private final ProcessService processService;

    @Operation(summary = "按流程类型统计", description = "统计各流程类型的平均耗时、超时率、处理量")
    @GetMapping("/stats")
    public Result<List<Map<String, Object>>> statsByProcessType() {
        return Result.success(processService.getStatsByProcessType());
    }
}

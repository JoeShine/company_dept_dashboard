package com.dept.dashboard.service;

import com.dept.dashboard.entity.ProcessPerformance;

import java.util.List;
import java.util.Map;

/**
 * 流程绩效服务接口
 */
public interface ProcessService {

    /** 按流程类型统计 */
    List<Map<String, Object>> getStatsByProcessType();
}

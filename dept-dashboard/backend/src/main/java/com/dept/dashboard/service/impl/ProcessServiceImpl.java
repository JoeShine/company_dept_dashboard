package com.dept.dashboard.service.impl;

import com.dept.dashboard.mapper.ProcessPerformanceMapper;
import com.dept.dashboard.service.ProcessService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

/**
 * 流程绩效服务实现
 */
@Service
@RequiredArgsConstructor
public class ProcessServiceImpl implements ProcessService {

    private final ProcessPerformanceMapper processMapper;

    @Override
    public List<Map<String, Object>> getStatsByProcessType() {
        return processMapper.statsByProcessType();
    }
}

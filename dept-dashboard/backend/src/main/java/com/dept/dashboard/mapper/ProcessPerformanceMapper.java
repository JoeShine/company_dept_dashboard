package com.dept.dashboard.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dept.dashboard.entity.ProcessPerformance;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;
import java.util.Map;

/**
 * 流程绩效表 Mapper接口
 */
@Mapper
public interface ProcessPerformanceMapper extends BaseMapper<ProcessPerformance> {

    /**
     * 按流程类型统计平均耗时和超时率
     */
    @Select("SELECT process_type AS name, " +
            "ROUND(AVG(duration_hours), 1) AS avgDuration, " +
            "ROUND(SUM(CASE WHEN is_overdue = '是' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS timeoutRate, " +
            "COUNT(*) AS monthlyVolume " +
            "FROM t_process_performance GROUP BY process_type")
    List<Map<String, Object>> statsByProcessType();
}

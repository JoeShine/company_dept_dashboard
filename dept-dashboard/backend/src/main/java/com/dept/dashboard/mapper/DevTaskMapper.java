package com.dept.dashboard.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dept.dashboard.entity.DevTask;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;
import java.util.Map;

/**
 * 开发任务信息表 Mapper接口
 */
@Mapper
public interface DevTaskMapper extends BaseMapper<DevTask> {

    /**
     * 按状态统计任务数量
     */
    @Select("SELECT dev_status AS name, COUNT(*) AS value FROM t_dev_task GROUP BY dev_status")
    List<Map<String, Object>> countByStatus();

    /**
     * 按优先级统计任务数量
     */
    @Select("SELECT priority AS name, COUNT(*) AS value FROM t_dev_task GROUP BY priority")
    List<Map<String, Object>> countByPriority();

    /**
     * 按涉及系统统计任务数量
     */
    @Select("SELECT involved_system AS name, COUNT(*) AS value FROM t_dev_task GROUP BY involved_system")
    List<Map<String, Object>> countBySystem();
}

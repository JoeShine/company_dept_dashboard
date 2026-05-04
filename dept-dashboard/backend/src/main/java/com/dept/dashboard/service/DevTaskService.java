package com.dept.dashboard.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.entity.DevTask;

import java.util.List;
import java.util.Map;

/**
 * 开发任务服务接口
 */
public interface DevTaskService {

    /** 分页查询开发任务 */
    PageResult<DevTask> pageList(int page, int size, String keyword, String status, String priority);

    /** 根据ID查询 */
    DevTask getById(Long id);

    /** 新增开发任务 */
    boolean create(DevTask devTask);

    /** 更新开发任务 */
    boolean update(DevTask devTask);

    /** 删除开发任务 */
    boolean delete(Long id);

    /** 获取任务统计（按状态） */
    List<Map<String, Object>> getStatsByStatus();

    /** 获取任务统计（按优先级） */
    List<Map<String, Object>> getStatsByPriority();

    /** 获取任务统计（按系统） */
    List<Map<String, Object>> getStatsBySystem();
}

package com.dept.dashboard.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.entity.RoutineWork;

/**
 * 例行工作服务接口
 */
public interface RoutineService {

    /** 分页查询 */
    PageResult<RoutineWork> pageList(int page, int size, String keyword, String status);

    /** 根据ID查询 */
    RoutineWork getById(Long id);

    /** 新增 */
    boolean create(RoutineWork routineWork);

    /** 更新 */
    boolean update(RoutineWork routineWork);
}

package com.dept.dashboard.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.entity.SupervisionTask;

/**
 * 督办事项服务接口
 */
public interface SupervisionService {

    /** 分页查询 */
    PageResult<SupervisionTask> pageList(int page, int size, String keyword, String status);

    /** 根据ID查询 */
    SupervisionTask getById(Long id);

    /** 更新督办状态/进度 */
    boolean update(SupervisionTask supervisionTask);
}

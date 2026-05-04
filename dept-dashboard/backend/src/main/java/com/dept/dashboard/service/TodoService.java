package com.dept.dashboard.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.entity.TodoItem;

/**
 * 待办事项服务接口
 */
public interface TodoService {

    /** 分页查询 */
    PageResult<TodoItem> pageList(int page, int size, String keyword, String status, String type);

    /** 根据ID查询 */
    TodoItem getById(Long id);

    /** 标记待办进入看板 */
    boolean markForDashboard(Long id, String reason, String marker);
}

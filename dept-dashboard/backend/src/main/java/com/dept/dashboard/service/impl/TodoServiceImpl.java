package com.dept.dashboard.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.entity.TodoItem;
import com.dept.dashboard.mapper.TodoItemMapper;
import com.dept.dashboard.service.TodoService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;

/**
 * 待办事项服务实现
 */
@Service
@RequiredArgsConstructor
public class TodoServiceImpl implements TodoService {

    private final TodoItemMapper todoItemMapper;

    @Override
    public PageResult<TodoItem> pageList(int page, int size, String keyword, String status, String type) {
        LambdaQueryWrapper<TodoItem> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(keyword)) {
            wrapper.like(TodoItem::getTodoTitle, keyword);
        }
        if (StringUtils.hasText(status)) {
            wrapper.eq(TodoItem::getTodoStatus, status);
        }
        if (StringUtils.hasText(type)) {
            wrapper.eq(TodoItem::getTodoType, type);
        }
        wrapper.orderByAsc(TodoItem::getDeadline);

        var pageResult = todoItemMapper.selectPage(new Page<>(page, size), wrapper);
        return new PageResult<>(pageResult.getTotal(), page, size, pageResult.getRecords());
    }

    @Override
    public TodoItem getById(Long id) {
        return todoItemMapper.selectById(id);
    }

    @Override
    public boolean markForDashboard(Long id, String reason, String marker) {
        TodoItem item = new TodoItem();
        item.setTodoId(id);
        item.setIsMarkedForDashboard("是");
        item.setMarkReason(reason);
        item.setMarkTime(LocalDateTime.now());
        item.setMarker(marker);
        return todoItemMapper.updateById(item) > 0;
    }
}

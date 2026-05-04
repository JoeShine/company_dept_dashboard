package com.dept.dashboard.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dept.dashboard.entity.TodoItem;
import org.apache.ibatis.annotations.Mapper;

/**
 * 待办事项表 Mapper接口
 */
@Mapper
public interface TodoItemMapper extends BaseMapper<TodoItem> {
}

package com.dept.dashboard.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dept.dashboard.entity.SupervisionTask;
import org.apache.ibatis.annotations.Mapper;

/**
 * 督办事项表 Mapper接口
 */
@Mapper
public interface SupervisionTaskMapper extends BaseMapper<SupervisionTask> {
}

package com.dept.dashboard.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dept.dashboard.entity.MeetingTask;
import org.apache.ibatis.annotations.Mapper;

/**
 * 例会数据采集表 Mapper接口
 */
@Mapper
public interface MeetingTaskMapper extends BaseMapper<MeetingTask> {
}

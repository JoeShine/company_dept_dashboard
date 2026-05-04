package com.dept.dashboard.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.entity.MeetingTask;
import com.dept.dashboard.mapper.MeetingTaskMapper;
import com.dept.dashboard.service.MeetingService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

/**
 * 例会数据服务实现
 */
@Service
@RequiredArgsConstructor
public class MeetingServiceImpl implements MeetingService {

    private final MeetingTaskMapper meetingTaskMapper;

    @Override
    public PageResult<MeetingTask> pageList(int page, int size, String keyword, String status) {
        LambdaQueryWrapper<MeetingTask> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(keyword)) {
            wrapper.like(MeetingTask::getTaskName, keyword);
        }
        if (StringUtils.hasText(status)) {
            wrapper.eq(MeetingTask::getCompletionStatus, status);
        }
        wrapper.orderByDesc(MeetingTask::getCreateTime);

        var pageResult = meetingTaskMapper.selectPage(new Page<>(page, size), wrapper);
        return new PageResult<>(pageResult.getTotal(), page, size, pageResult.getRecords());
    }

    @Override
    public MeetingTask getById(Long id) {
        return meetingTaskMapper.selectById(id);
    }

    @Override
    public boolean create(MeetingTask meetingTask) {
        return meetingTaskMapper.insert(meetingTask) > 0;
    }

    @Override
    public boolean update(MeetingTask meetingTask) {
        return meetingTaskMapper.updateById(meetingTask) > 0;
    }

    @Override
    public boolean delete(Long id) {
        return meetingTaskMapper.deleteById(id) > 0;
    }
}

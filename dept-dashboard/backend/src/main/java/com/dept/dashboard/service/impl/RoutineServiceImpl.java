package com.dept.dashboard.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.entity.RoutineWork;
import com.dept.dashboard.mapper.RoutineWorkMapper;
import com.dept.dashboard.service.RoutineService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

/**
 * 例行工作服务实现
 */
@Service
@RequiredArgsConstructor
public class RoutineServiceImpl implements RoutineService {

    private final RoutineWorkMapper routineWorkMapper;

    @Override
    public PageResult<RoutineWork> pageList(int page, int size, String keyword, String status) {
        LambdaQueryWrapper<RoutineWork> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(keyword)) {
            wrapper.like(RoutineWork::getWorkName, keyword);
        }
        if (StringUtils.hasText(status)) {
            wrapper.eq(RoutineWork::getCompletionStatus, status);
        }
        wrapper.orderByDesc(RoutineWork::getCreateTime);

        var pageResult = routineWorkMapper.selectPage(new Page<>(page, size), wrapper);
        return new PageResult<>(pageResult.getTotal(), page, size, pageResult.getRecords());
    }

    @Override
    public RoutineWork getById(Long id) {
        return routineWorkMapper.selectById(id);
    }

    @Override
    public boolean create(RoutineWork routineWork) {
        return routineWorkMapper.insert(routineWork) > 0;
    }

    @Override
    public boolean update(RoutineWork routineWork) {
        return routineWorkMapper.updateById(routineWork) > 0;
    }
}

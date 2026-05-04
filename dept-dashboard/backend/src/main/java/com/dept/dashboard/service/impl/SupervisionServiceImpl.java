package com.dept.dashboard.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.entity.SupervisionTask;
import com.dept.dashboard.mapper.SupervisionTaskMapper;
import com.dept.dashboard.service.SupervisionService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

/**
 * 督办事项服务实现
 * <p>
 * 注意：督办数据来源于公司督办看板同步，不支持手工新增，仅支持状态更新
 * </p>
 */
@Service
@RequiredArgsConstructor
public class SupervisionServiceImpl implements SupervisionService {

    private final SupervisionTaskMapper supervisionTaskMapper;

    @Override
    public PageResult<SupervisionTask> pageList(int page, int size, String keyword, String status) {
        LambdaQueryWrapper<SupervisionTask> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(keyword)) {
            wrapper.like(SupervisionTask::getSupervisionAction, keyword);
        }
        if (StringUtils.hasText(status)) {
            wrapper.eq(SupervisionTask::getSupervisionStatus, status);
        }
        wrapper.orderByDesc(SupervisionTask::getCreateTime);

        var pageResult = supervisionTaskMapper.selectPage(new Page<>(page, size), wrapper);
        return new PageResult<>(pageResult.getTotal(), page, size, pageResult.getRecords());
    }

    @Override
    public SupervisionTask getById(Long id) {
        return supervisionTaskMapper.selectById(id);
    }

    @Override
    public boolean update(SupervisionTask supervisionTask) {
        return supervisionTaskMapper.updateById(supervisionTask) > 0;
    }
}

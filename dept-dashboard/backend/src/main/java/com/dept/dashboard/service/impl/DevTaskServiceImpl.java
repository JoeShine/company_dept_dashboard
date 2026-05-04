package com.dept.dashboard.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.entity.DevTask;
import com.dept.dashboard.mapper.DevTaskMapper;
import com.dept.dashboard.service.DevTaskService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.List;
import java.util.Map;

/**
 * 开发任务服务实现
 */
@Service
@RequiredArgsConstructor
public class DevTaskServiceImpl implements DevTaskService {

    private final DevTaskMapper devTaskMapper;

    @Override
    public PageResult<DevTask> pageList(int page, int size, String keyword, String status, String priority) {
        LambdaQueryWrapper<DevTask> wrapper = new LambdaQueryWrapper<>();
        // 关键字搜索（需求名称/需求内容）
        if (StringUtils.hasText(keyword)) {
            wrapper.and(w -> w.like(DevTask::getRequirementName, keyword)
                    .or().like(DevTask::getRequirementContent, keyword));
        }
        // 状态过滤
        if (StringUtils.hasText(status)) {
            wrapper.eq(DevTask::getDevStatus, status);
        }
        // 优先级过滤
        if (StringUtils.hasText(priority)) {
            wrapper.eq(DevTask::getPriority, priority);
        }
        wrapper.orderByDesc(DevTask::getCreateTime);

        IPage<DevTask> pageResult = devTaskMapper.selectPage(new Page<>(page, size), wrapper);
        return new PageResult<>(pageResult.getTotal(), page, size, pageResult.getRecords());
    }

    @Override
    public DevTask getById(Long id) {
        return devTaskMapper.selectById(id);
    }

    @Override
    public boolean create(DevTask devTask) {
        return devTaskMapper.insert(devTask) > 0;
    }

    @Override
    public boolean update(DevTask devTask) {
        return devTaskMapper.updateById(devTask) > 0;
    }

    @Override
    public boolean delete(Long id) {
        return devTaskMapper.deleteById(id) > 0;
    }

    @Override
    public List<Map<String, Object>> getStatsByStatus() {
        return devTaskMapper.countByStatus();
    }

    @Override
    public List<Map<String, Object>> getStatsByPriority() {
        return devTaskMapper.countByPriority();
    }

    @Override
    public List<Map<String, Object>> getStatsBySystem() {
        return devTaskMapper.countBySystem();
    }
}

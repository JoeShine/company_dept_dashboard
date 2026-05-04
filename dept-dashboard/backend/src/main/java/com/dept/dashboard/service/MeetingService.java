package com.dept.dashboard.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.dept.dashboard.common.PageResult;
import com.dept.dashboard.entity.MeetingTask;

/**
 * 例会数据服务接口
 */
public interface MeetingService {

    /** 分页查询 */
    PageResult<MeetingTask> pageList(int page, int size, String keyword, String status);

    /** 根据ID查询 */
    MeetingTask getById(Long id);

    /** 新增 */
    boolean create(MeetingTask meetingTask);

    /** 更新 */
    boolean update(MeetingTask meetingTask);

    /** 删除 */
    boolean delete(Long id);
}

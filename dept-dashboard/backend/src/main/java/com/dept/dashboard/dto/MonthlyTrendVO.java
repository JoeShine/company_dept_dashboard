package com.dept.dashboard.dto;

import lombok.Data;

import java.util.List;

/**
 * 月度趋势数据VO
 */
@Data
public class MonthlyTrendVO {

    /** 月份列表 */
    private List<String> months;

    /** 每月完成数 */
    private List<Integer> completed;

    /** 每月创建数 */
    private List<Integer> created;

    /** 每月逾期数 */
    private List<Integer> overdue;
}

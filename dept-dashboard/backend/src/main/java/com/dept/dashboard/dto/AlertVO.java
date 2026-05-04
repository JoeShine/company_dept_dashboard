package com.dept.dashboard.dto;

import lombok.Data;

/**
 * 预警信息VO
 */
@Data
public class AlertVO {

    /** 预警ID */
    private Long id;

    /** 预警类型（overdue/supervision/meeting/process） */
    private String type;

    /** 预警级别（high/medium/low） */
    private String level;

    /** 预警标题 */
    private String title;

    /** 预警来源 */
    private String source;

    /** 预警时间 */
    private String time;
}

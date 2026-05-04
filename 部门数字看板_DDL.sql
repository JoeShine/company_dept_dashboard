-- ============================================================================
-- 企管部部门数字看板 - 数据库DDL脚本
-- ============================================================================
-- 数据库类型: Oracle 11g / 达梦DM8
-- 脚本版本: v1.0
-- 创建日期: 2025-05
-- 说明: 本脚本包含所有业务表、辅助表、序列、索引、视图、物化视图的定义
-- 执行顺序: 序列 → 表 → 索引 → 外键 → 初始化数据 → 视图 → 物化视图
-- 兼容性: Oracle 11g R2+ / 达梦DM8+
-- ============================================================================

-- ============================================================================
-- 第一部分：序列定义（用于自增主键）
-- ============================================================================
-- 说明: 每张表对应一个序列，起始值1000，步长1
-- Oracle 11g不支持IDENTITY列，需使用序列+触发器
-- 达梦DM8支持IDENTITY列，但为兼容性统一使用序列

CREATE SEQUENCE seq_meeting_task START WITH 1000 INCREMENT BY 1 NOCACHE;      -- 例会数据采集表序列
CREATE SEQUENCE seq_supervision_task START WITH 1000 INCREMENT BY 1 NOCACHE;  -- 督办事项表序列
CREATE SEQUENCE seq_dev_task START WITH 1000 INCREMENT BY 1 NOCACHE;          -- 开发任务表序列
CREATE SEQUENCE seq_routine_work START WITH 1000 INCREMENT BY 1 NOCACHE;      -- 例行工作表序列
CREATE SEQUENCE seq_routine_execution START WITH 1000 INCREMENT BY 1 NOCACHE; -- 例行工作执行记录序列
CREATE SEQUENCE seq_fixed_asset START WITH 1000 INCREMENT BY 1 NOCACHE;       -- 固投项目表序列
CREATE SEQUENCE seq_budget START WITH 1000 INCREMENT BY 1 NOCACHE;            -- 预算执行表序列
CREATE SEQUENCE seq_process_perf START WITH 1000 INCREMENT BY 1 NOCACHE;      -- 流程绩效表序列
CREATE SEQUENCE seq_todo_item START WITH 1000 INCREMENT BY 1 NOCACHE;         -- 待办事项表序列
CREATE SEQUENCE seq_dashboard_mark START WITH 1000 INCREMENT BY 1 NOCACHE;    -- 看板标记表序列
CREATE SEQUENCE seq_work_hint START WITH 1000 INCREMENT BY 1 NOCACHE;         -- 工作提示表序列
CREATE SEQUENCE seq_user START WITH 1000 INCREMENT BY 1 NOCACHE;              -- 用户表序列
CREATE SEQUENCE seq_department START WITH 1000 INCREMENT BY 1 NOCACHE;        -- 部门表序列
CREATE SEQUENCE seq_system_info START WITH 1000 INCREMENT BY 1 NOCACHE;       -- 系统表序列
CREATE SEQUENCE seq_code_table START WITH 1000 INCREMENT BY 1 NOCACHE;        -- 通用代码表序列
CREATE SEQUENCE seq_role START WITH 1000 INCREMENT BY 1 NOCACHE;              -- 角色表序列
CREATE SEQUENCE seq_project START WITH 1000 INCREMENT BY 1 NOCACHE;           -- 项目表序列
CREATE SEQUENCE seq_project_node START WITH 1000 INCREMENT BY 1 NOCACHE;      -- 项目节点表序列
CREATE SEQUENCE seq_fa_node START WITH 1000 INCREMENT BY 1 NOCACHE;           -- 固投节点表序列
CREATE SEQUENCE seq_operation_log START WITH 1000 INCREMENT BY 1 NOCACHE;     -- 操作日志序列
CREATE SEQUENCE seq_sync_task START WITH 1000 INCREMENT BY 1 NOCACHE;         -- 同步任务序列
CREATE SEQUENCE seq_sync_log START WITH 1000 INCREMENT BY 1 NOCACHE;          -- 同步日志序列
CREATE SEQUENCE seq_datasource_config START WITH 1000 INCREMENT BY 1 NOCACHE; -- 数据源配置序列

-- ============================================================================
-- 第二部分：业务表定义
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 2.1 例会数据采集表（t_meeting_task）
-- 用途: 存储例会KPI、部门计划等任务数据
-- 数据来源: 系统自动抽取(70%) + 手工填报(30%)
-- ----------------------------------------------------------------------------
CREATE TABLE t_meeting_task (
    task_id                  NUMBER          NOT NULL,     -- 任务唯一标识（主键，由序列生成）
    task_code                VARCHAR2(30)    NOT NULL,     -- 任务编号（业务编码，如TASK-20250501-001）
    task_source_kpi          VARCHAR2(20),                 -- KPI来源类型（枚举：承接督办/周例会/月例会/年度计划）
    task_source              VARCHAR2(50),                 -- 详细来源说明
    task_name                VARCHAR2(200)   NOT NULL,     -- 任务名称（简明标题）
    task_target              VARCHAR2(500),                -- 任务目标（要达成的目标描述）
    required_completion_time DATE,                         -- 要求完成时间（DATE类型，用于超期计算）
    completion_status        VARCHAR2(20)    DEFAULT '进行中', -- 完成状态（枚举：已完成/进行中/超期未完/节点未到）
    current_progress         VARCHAR2(1000),               -- 截止目前完成工作（当前进展详细说明）
    overdue_reason           VARCHAR2(500),                -- 超期原因（超期时必填）
    deliverable              VARCHAR2(500),                -- 交付物（输出成果/交付物清单）
    risk                     VARCHAR2(500),                -- 风险（识别的风险点）
    countermeasure           VARCHAR2(500),                -- 应对措施（风险应对措施）
    estimated_completion_time DATE,                        -- 预计完成时间（超期后重新预估）
    department_section       VARCHAR2(50),                 -- 科室（责任科室）
    responsible_person       VARCHAR2(20),                 -- 责任人（具体执行责任人）
    responsible_dept         VARCHAR2(50),                 -- 责任部门（部门名称）
    responsible_leader       VARCHAR2(20),                 -- 责任领导（部门领导）
    task_category            VARCHAR2(20),                 -- 任务类别（枚举：承接督办/部门任务/年度计划）
    is_key_item              VARCHAR2(2)     DEFAULT '否', -- 是否例会重点说明（枚举：是/否）
    reporter                 VARCHAR2(20),                 -- 填报人
    sort_order               NUMBER          DEFAULT 999,  -- 顺序号（展示排序，默认999）
    data_source              VARCHAR2(20)    DEFAULT '手工填报', -- 数据来源（枚举：系统抽取/手工填报）
    sync_time                TIMESTAMP,                    -- 同步时间（系统抽取时记录同步时间）
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP, -- 创建时间
    update_time              TIMESTAMP,                    -- 更新时间
    CONSTRAINT pk_meeting_task PRIMARY KEY (task_id),
    CONSTRAINT uk_meeting_task_code UNIQUE (task_code),
    CONSTRAINT chk_meeting_status CHECK (completion_status IN ('已完成','进行中','超期未完','节点未到')),
    CONSTRAINT chk_meeting_key CHECK (is_key_item IN ('是','否')),
    CONSTRAINT chk_meeting_source CHECK (data_source IN ('系统抽取','手工填报'))
);

COMMENT ON TABLE t_meeting_task IS '例会数据采集表 - 存储KPI指标、部门计划等例会任务数据';
COMMENT ON COLUMN t_meeting_task.task_id IS '任务唯一标识（主键，由序列seq_meeting_task生成）';
COMMENT ON COLUMN t_meeting_task.task_code IS '任务编号（业务编码，格式TASK-YYYYMMDD-XXX）';
COMMENT ON COLUMN t_meeting_task.completion_status IS '完成状态（枚举：已完成/进行中/超期未完/节点未到）';

-- ----------------------------------------------------------------------------
-- 2.2 督办事项表（t_supervision_task）
-- 用途: 存储从公司督办看板同步的督办事项
-- 数据来源: 公司督办看板API自动同步（非手工填报）
-- ----------------------------------------------------------------------------
CREATE TABLE t_supervision_task (
    supervision_id           NUMBER          NOT NULL,     -- 督办唯一标识（主键）
    supervision_code         VARCHAR2(30)    NOT NULL,     -- 督办编号（格式DB-YYYYMMDD-XXX）
    supervision_source       VARCHAR2(30),                 -- 督办来源（枚举：党委会总办会/月例会/周例会/第一议题）
    supervision_action       VARCHAR2(500)   NOT NULL,     -- 督办行动项（督办核心内容）
    implementation_measures  VARCHAR2(1000),               -- 贯彻落实工作措施
    required_completion_time DATE,                         -- 要求完成时间
    responsible_dept         VARCHAR2(50),                 -- 责任部门
    responsible_leader       VARCHAR2(20),                 -- 具体责任人（部门领导）
    responsible_person       VARCHAR2(20),                 -- 执行责任人
    deliverable              VARCHAR2(500),                -- 输出物/交付物
    supervision_status       VARCHAR2(20)    DEFAULT '进行中', -- 督办状态（枚举：进行中/已完成/超期未完）
    completion_status        VARCHAR2(20),                 -- 完成情况（枚举：已完成/进行中/超期未完）
    current_progress         VARCHAR2(1000),               -- 截止目前完成工作
    actual_completion_time   DATE,                         -- 实际完成时间
    risk                     VARCHAR2(500),                -- 风险
    countermeasure           VARCHAR2(500),                -- 应对措施
    estimated_completion_time DATE,                        -- 预计完成时间
    remark                   VARCHAR2(500),                -- 备注
    data_source              VARCHAR2(20)    DEFAULT '公司督办看板同步', -- 数据来源（固定为公司督办看板同步）
    sync_time                TIMESTAMP,                    -- 同步时间（公司督办系统同步时间）
    feedback_status          VARCHAR2(20)    DEFAULT '待反馈', -- 反馈状态（枚举：已反馈/待反馈/待审核）
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_supervision_task PRIMARY KEY (supervision_id),
    CONSTRAINT uk_supervision_code UNIQUE (supervision_code),
    CONSTRAINT chk_supervision_status CHECK (supervision_status IN ('进行中','已完成','超期未完'))
);

COMMENT ON TABLE t_supervision_task IS '督办事项表 - 从公司督办看板API同步的督办事项数据';

-- ----------------------------------------------------------------------------
-- 2.3 开发任务信息表（t_dev_task）
-- 用途: 存储信息化需求、Bug修复等开发任务
-- 数据来源: 手工填报(30%)/IT运维系统(40%)/Bug反馈系统(30%)
-- ----------------------------------------------------------------------------
CREATE TABLE t_dev_task (
    task_id                  NUMBER          NOT NULL,     -- 任务唯一标识（主键）
    source_code              VARCHAR2(30),                 -- 来源编号（IT运维工单号/Bug编号/内部编号）
    apply_dept               VARCHAR2(50),                 -- 申请部门
    applicant                VARCHAR2(20),                 -- 申请人
    requirement_name         VARCHAR2(200)   NOT NULL,     -- 需求名称
    requirement_content      VARCHAR2(2000),               -- 需求内容（详细描述）
    requirement_type         VARCHAR2(20),                 -- 需求类型（枚举：新功能开发/功能优化/Bug修复/系统维护）
    analysis_opinion         VARCHAR2(500),                -- 信息化分析意见
    requirement_status       VARCHAR2(20)    DEFAULT '需求池', -- 需求状态（枚举：需求池/分析中/开发中/测试中/已上线/已关闭）
    dev_status               VARCHAR2(20)    DEFAULT '未开始', -- 开发状态（枚举：未开始/进行中/已完成/暂停）
    involved_system          VARCHAR2(100),                -- 涉及系统（如OA/督办/例会/开发等）
    responsible_person       VARCHAR2(20),                 -- 开发责任人
    plan_completion_time     DATE,                         -- 计划完成时间
    estimated_hours          NUMBER,                       -- 预估工时（人时）
    actual_hours             NUMBER,                       -- 实际工时（人时）
    priority                 VARCHAR2(10)    DEFAULT '中', -- 优先级（枚举：高/中/低）
    current_task             VARCHAR2(200),                -- 当前任务
    task_node                VARCHAR2(100),                -- 任务节点
    is_dept_control          VARCHAR2(2)     DEFAULT '否', -- 是否部门管控项（枚举：是/否）
    progress_desc            VARCHAR2(500),                -- 进展说明
    data_source              VARCHAR2(30),                 -- 数据来源（枚举：手工填报/IT运维系统同步/Bug反馈系统同步）
    actual_completion_time   DATE,                         -- 实际完成时间
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    update_time              TIMESTAMP,
    sync_time                TIMESTAMP,                    -- 同步时间（IT运维/Bug系统同步时间）
    CONSTRAINT pk_dev_task PRIMARY KEY (task_id),
    CONSTRAINT chk_dev_priority CHECK (priority IN ('高','中','低')),
    CONSTRAINT chk_dev_source CHECK (data_source IN ('手工填报','IT运维系统同步','Bug反馈系统同步'))
);

COMMENT ON TABLE t_dev_task IS '开发任务信息表 - 三渠道汇聚的信息化需求和Bug修复任务';

-- ----------------------------------------------------------------------------
-- 2.4 例行工作信息表（t_routine_work）
-- 用途: 存储年度例行工作定义，按周期类型和频率拆分到全年
-- ----------------------------------------------------------------------------
CREATE TABLE t_routine_work (
    work_id                  NUMBER          NOT NULL,     -- 例行工作唯一标识（主键）
    work_code                VARCHAR2(30)    NOT NULL,     -- 编号（格式LX-XXX-YYYY）
    department_section       VARCHAR2(50),                 -- 科室
    work_name                VARCHAR2(200)   NOT NULL,     -- 工作内容
    action_item              VARCHAR2(500),                -- 行动项
    deliverable              VARCHAR2(500),                -- 成果交付物
    cycle_type               VARCHAR2(10),                 -- 周期类型（枚举：日/周/月/季/半年/年）
    frequency                VARCHAR2(50),                 -- 发生频率（如：每日/每周/每月）
    time_node                DATE,                         -- 时间节点（下次需完成时间）
    completion_status        VARCHAR2(20)    DEFAULT '待执行', -- 完成状态（枚举：待执行/进行中/已完成/逾期）
    actual_completion_time   DATE,                         -- 实际完成时间
    responsible_person       VARCHAR2(20),                 -- 具体责任人
    assistant                VARCHAR2(20),                 -- 配合人
    annual_plan              VARCHAR2(100),                -- 年度规划时间
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_routine_work PRIMARY KEY (work_id),
    CONSTRAINT uk_routine_work_code UNIQUE (work_code)
);

COMMENT ON TABLE t_routine_work IS '例行工作信息表 - 按发生频率拆分到全年的例行工作定义';

-- ----------------------------------------------------------------------------
-- 2.5 例行工作执行记录表（t_routine_work_execution）
-- 用途: 例行工作按频率拆分后的每次执行记录
-- ----------------------------------------------------------------------------
CREATE TABLE t_routine_work_execution (
    execution_id             NUMBER          NOT NULL,     -- 执行记录ID（主键）
    work_id                  NUMBER          NOT NULL,     -- 关联例行工作ID（外键→t_routine_work）
    department_section       VARCHAR2(50),                 -- 科室
    work_name                VARCHAR2(200),                -- 工作内容
    action_item              VARCHAR2(500),                -- 行动项
    plan_completion_time     DATE,                         -- 计划完成时间
    actual_completion_time   DATE,                         -- 实际完成时间
    execution_status         VARCHAR2(20)    DEFAULT '待执行', -- 完成状态（枚举：待执行/进行中/已完成/逾期）
    deliverable              VARCHAR2(500),                -- 成果交付物
    responsible_person       VARCHAR2(20),                 -- 具体责任人
    assistant                VARCHAR2(20),                 -- 配合人
    year                     NUMBER,                       -- 年份（如2025）
    month                    NUMBER,                       -- 月份（01-12）
    cycle_sequence           NUMBER,                       -- 周期序号（第X次执行）
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_routine_execution PRIMARY KEY (execution_id),
    CONSTRAINT fk_routine_execution_work FOREIGN KEY (work_id) REFERENCES t_routine_work(work_id)
);

COMMENT ON TABLE t_routine_work_execution IS '例行工作执行记录表 - 按频率拆分后的每条执行记录';

-- ----------------------------------------------------------------------------
-- 2.6 固定资产投资项目实施进展表（t_fixed_asset_project）
-- 用途: 固定资产投资项目进度跟踪，含14个关键节点
-- 数据来源: Excel导入 + 在线填报
-- ----------------------------------------------------------------------------
CREATE TABLE t_fixed_asset_project (
    project_id               NUMBER          NOT NULL,     -- 项目唯一标识（主键）
    project_category         VARCHAR2(50),                 -- 项目分类
    equipment_name           VARCHAR2(200),                -- 设备/项目名称
    quantity                 NUMBER,                       -- 数量
    estimated_investment     NUMBER,                       -- 概算投资额（万元）
    completed_investment     NUMBER,                       -- 已完成投资额（万元）
    planned_investment       NUMBER,                       -- 计划投资额（万元）
    responsible_dept         VARCHAR2(50),                 -- 责任部门
    responsible_person       VARCHAR2(20),                 -- 责任人
    completion_status        VARCHAR2(20)    DEFAULT '未开始', -- 整体完成情况
    is_supervision           VARCHAR2(2)     DEFAULT '否', -- 是否督办项目
    -- 节点1: 技术需求分析方案评审
    node1_time               DATE,                         -- 技术需求分析方案评审完成时间
    node1_condition          VARCHAR2(20),                 -- 技术需求分析方案评审条件
    -- 节点2: 设备调研报告需求评审
    node2_time               DATE,                         -- 设备调研报告评审完成时间
    node2_condition          VARCHAR2(20),                 -- 设备调研报告评审条件
    -- 节点3: 设计方案评审1
    node3_time               DATE,
    node3_condition          VARCHAR2(20),
    -- 节点4: 比质比价会招标会
    node4_time               DATE,
    node4_condition          VARCHAR2(20),
    -- 节点5: 签订技术协议
    node5_time               DATE,
    node5_condition          VARCHAR2(20),
    -- 节点6: 设计方案评审2
    node6_time               DATE,
    node6_condition          VARCHAR2(20),
    -- 节点7: 签订合同
    node7_time               DATE,
    node7_condition          VARCHAR2(20),
    -- 节点8: 预付款支付
    node8_time               DATE,
    node8_condition          VARCHAR2(20),
    -- 节点9: 开箱
    node9_time               DATE,
    node9_condition          VARCHAR2(20),
    -- 节点10: 验收大纲评审
    node10_time              DATE,
    node10_condition         VARCHAR2(20),
    -- 节点11: 签订验收报告
    node11_time              DATE,
    node11_condition         VARCHAR2(20),
    -- 节点12: 验收款支付
    node12_time              DATE,
    node12_condition         VARCHAR2(20),
    -- 节点13: 质保金支付确认单
    node13_time              DATE,
    node13_condition         VARCHAR2(20),
    -- 节点14: 质保金支付
    node14_time              DATE,
    node14_condition         VARCHAR2(20),
    -- 数据来源追踪
    import_time              TIMESTAMP,                    -- 导入时间
    importer                 VARCHAR2(20),                 -- 导入人
    data_source              VARCHAR2(20)    DEFAULT '在线填报', -- 数据来源（枚举：Excel导入/在线填报）
    CONSTRAINT pk_fixed_asset_project PRIMARY KEY (project_id)
);

COMMENT ON TABLE t_fixed_asset_project IS '固定资产投资项目实施进展表 - 含14个关键节点的固投项目跟踪';

-- ----------------------------------------------------------------------------
-- 2.7 预算执行数据表（t_budget_execution）
-- 用途: 预算科目执行情况跟踪
-- 数据来源: Excel导入 + 在线填报
-- ----------------------------------------------------------------------------
CREATE TABLE t_budget_execution (
    budget_id                NUMBER          NOT NULL,
    budget_year              NUMBER          NOT NULL,     -- 年度
    department_section       VARCHAR2(50),                 -- 科室
    budget_subject           VARCHAR2(100),                -- 预算科目名称
    annual_budget            NUMBER,                       -- 年度预算金额（万元）
    cumulative_execution     NUMBER,                       -- 累计执行金额（万元）
    monthly_execution        NUMBER,                       -- 本月执行金额（万元）
    execution_rate           NUMBER,                       -- 执行率（%）
    remark                   VARCHAR2(500),                -- 备注
    report_date              DATE,                         -- 填报时间
    reporter                 VARCHAR2(20),                 -- 填报人
    data_source              VARCHAR2(20)    DEFAULT '在线填报',
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_budget_execution PRIMARY KEY (budget_id)
);

COMMENT ON TABLE t_budget_execution IS '预算执行数据表 - 预算科目执行情况跟踪';

-- ----------------------------------------------------------------------------
-- 2.8 流程绩效表（t_process_performance）
-- 用途: 各系统流程节点处理效率统计
-- 数据来源: ETL从各系统日志自动采集
-- ----------------------------------------------------------------------------
CREATE TABLE t_process_performance (
    process_id               NUMBER          NOT NULL,
    process_type             VARCHAR2(50),                 -- 流程类型（如报销审批/合同审批/采购申请等）
    node_name                VARCHAR2(100),                -- 节点名称
    node_type                VARCHAR2(20),                 -- 节点类型（枚举：审批/会签/抄送/条件判断）
    handler                  VARCHAR2(20),                 -- 处理人
    handler_dept             VARCHAR2(50),                 -- 处理部门
    arrive_time              TIMESTAMP,                    -- 到达时间
    start_handle_time        TIMESTAMP,                    -- 开始处理时间
    completion_time          TIMESTAMP,                    -- 完成时间
    duration_hours           NUMBER,                       -- 耗时（小时）
    handle_result            VARCHAR2(20),                 -- 处理结果（枚举：通过/驳回/转交/退回）
    handle_opinion           VARCHAR2(500),                -- 处理意见
    is_overdue               VARCHAR2(2)     DEFAULT '否', -- 是否超时
    overdue_hours            NUMBER          DEFAULT 0,    -- 超时时长（小时）
    system_source            VARCHAR2(30),                 -- 系统来源（枚举：OA/督办/例会/开发/固投）
    collect_time             TIMESTAMP,                    -- 采集时间
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    CONSTRAINT pk_process_performance PRIMARY KEY (process_id)
);

COMMENT ON TABLE t_process_performance IS '流程绩效表 - 各系统流程节点处理效率统计';

-- ----------------------------------------------------------------------------
-- 2.9 待办事项表（t_todo_item）
-- 用途: 各系统待办汇聚
-- ----------------------------------------------------------------------------
CREATE TABLE t_todo_item (
    todo_id                  NUMBER          NOT NULL,
    todo_source              VARCHAR2(30),                 -- 待办来源（枚举：OA/督办/例会/IT运维/Bug反馈/固投/开发）
    todo_code                VARCHAR2(30),                 -- 原系统编号
    todo_title               VARCHAR2(200)   NOT NULL,     -- 待办标题
    todo_type                VARCHAR2(20),                 -- 待办类型（枚举：审批/督办/任务/Bug/项目节点）
    responsible_person       VARCHAR2(20),                 -- 责任人
    responsible_dept         VARCHAR2(50),                 -- 责任部门
    deadline                 TIMESTAMP,                    -- 截止时间
    todo_status              VARCHAR2(20)    DEFAULT '待处理', -- 待办状态（枚举：待处理/进行中/已完成/超期）
    is_marked_for_dashboard  VARCHAR2(2)     DEFAULT '否', -- 是否已标记进入部门看板
    mark_reason              VARCHAR2(500),                -- 标记原因
    mark_time                TIMESTAMP,                    -- 标记时间
    marker                   VARCHAR2(20),                 -- 标记操作人
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_todo_item PRIMARY KEY (todo_id)
);

COMMENT ON TABLE t_todo_item IS '待办事项表 - 各系统待办汇聚';

-- ----------------------------------------------------------------------------
-- 2.10 看板标记表（t_dashboard_mark）
-- ----------------------------------------------------------------------------
CREATE TABLE t_dashboard_mark (
    mark_id                  NUMBER          NOT NULL,
    mark_type                VARCHAR2(30),                 -- 标记类型（枚举：进入部门看板/进入公司例会看板）
    content_source           VARCHAR2(50),                 -- 内容来源
    content_id               VARCHAR2(30),                 -- 内容ID
    content_type             VARCHAR2(20),                 -- 内容类型（枚举：KPI/项目/流程/固投/开发/例行/督办/待办）
    marker                   VARCHAR2(20),                 -- 标记人
    mark_time                TIMESTAMP       DEFAULT SYSTIMESTAMP, -- 标记时间
    mark_reason              VARCHAR2(500),                -- 标记原因或汇报要点
    display_method           VARCHAR2(20),                 -- 展示方式（枚举：指标卡片/进度条/图表/列表）
    is_valid                 VARCHAR2(2)     DEFAULT '是', -- 是否有效
    canceller                VARCHAR2(20),                 -- 取消人
    cancel_time              TIMESTAMP,                    -- 取消时间
    cancel_reason            VARCHAR2(500),                -- 取消原因
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_dashboard_mark PRIMARY KEY (mark_id)
);

COMMENT ON TABLE t_dashboard_mark IS '看板标记表 - 管理内容进入部门看板/公司例会看板的标记';

-- ----------------------------------------------------------------------------
-- 2.11 工作提示表（t_work_hint）
-- ----------------------------------------------------------------------------
CREATE TABLE t_work_hint (
    hint_id                  NUMBER          NOT NULL,
    work_task                VARCHAR2(200),                -- 工作任务
    hint_content             VARCHAR2(500),                -- 提示内容
    time_requirement         VARCHAR2(200),                -- 时间要求
    responsible_dept         VARCHAR2(50),                 -- 责任部门
    status                   VARCHAR2(20)    DEFAULT '待处理', -- 状态（枚举：待处理/已完成）
    reporter                 VARCHAR2(20),                 -- 填报人
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_work_hint PRIMARY KEY (hint_id)
);

-- ----------------------------------------------------------------------------
-- 2.12 部门表（t_department）
-- ----------------------------------------------------------------------------
CREATE TABLE t_department (
    dept_id                  NUMBER          NOT NULL,
    dept_name                VARCHAR2(50)    NOT NULL,     -- 部门名称
    dept_code                VARCHAR2(20)    NOT NULL,     -- 部门编码
    parent_dept_id           NUMBER,                       -- 上级部门ID
    leader_id                NUMBER,                       -- 部门负责人ID
    section_list             VARCHAR2(200),                -- 下属科室列表（逗号分隔）
    sort_order               NUMBER          DEFAULT 0,    -- 排序号
    status                   VARCHAR2(10)    DEFAULT '正常', -- 状态（枚举：正常/停用）
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_department PRIMARY KEY (dept_id)
);

-- ----------------------------------------------------------------------------
-- 2.13 用户表（t_user）
-- ----------------------------------------------------------------------------
CREATE TABLE t_user (
    user_id                  NUMBER          NOT NULL,
    username                 VARCHAR2(50)    NOT NULL,     -- 登录用户名
    real_name                VARCHAR2(20),                 -- 真实姓名
    employee_no              VARCHAR2(20),                 -- 员工工号
    dept_id                  NUMBER,                       -- 所属部门ID（外键→t_department）
    section_id               NUMBER,                       -- 所属科室ID
    position                 VARCHAR2(50),                 -- 岗位
    phone                    VARCHAR2(20),                 -- 手机号
    email                    VARCHAR2(50),                 -- 邮箱
    status                   VARCHAR2(10)    DEFAULT '在职', -- 状态（枚举：在职/离职/停用）
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_user PRIMARY KEY (user_id),
    CONSTRAINT uk_user_username UNIQUE (username),
    CONSTRAINT fk_user_dept FOREIGN KEY (dept_id) REFERENCES t_department(dept_id)
);

-- ----------------------------------------------------------------------------
-- 2.14 角色表（t_role）
-- ----------------------------------------------------------------------------
CREATE TABLE t_role (
    role_id                  NUMBER          NOT NULL,
    role_name                VARCHAR2(50)    NOT NULL,     -- 角色名称（如部门领导/综管人员/管理员等）
    role_code                VARCHAR2(20)    NOT NULL,     -- 角色编码
    description              VARCHAR2(200),                -- 角色描述
    status                   VARCHAR2(10)    DEFAULT '正常',
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_role PRIMARY KEY (role_id)
);

-- ----------------------------------------------------------------------------
-- 2.15 用户角色关联表（t_user_role）
-- ----------------------------------------------------------------------------
CREATE TABLE t_user_role (
    id                       NUMBER          NOT NULL,
    user_id                  NUMBER          NOT NULL,     -- 用户ID（外键→t_user）
    role_id                  NUMBER          NOT NULL,     -- 角色ID（外键→t_role）
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    CONSTRAINT pk_user_role PRIMARY KEY (id),
    CONSTRAINT fk_ur_user FOREIGN KEY (user_id) REFERENCES t_user(user_id),
    CONSTRAINT fk_ur_role FOREIGN KEY (role_id) REFERENCES t_role(role_id)
);

-- ----------------------------------------------------------------------------
-- 2.16 系统表（t_system_info）
-- ----------------------------------------------------------------------------
CREATE TABLE t_system_info (
    system_id                NUMBER          NOT NULL,
    system_name              VARCHAR2(50)    NOT NULL,     -- 系统名称
    system_code              VARCHAR2(20)    NOT NULL,     -- 系统编码
    system_type              VARCHAR2(20),                 -- 系统类型（枚举：OA/督办/例会/开发/固投等）
    system_url               VARCHAR2(200),                -- 系统URL
    api_url                  VARCHAR2(200),                -- API接口地址
    api_key                  VARCHAR2(200),                -- API密钥（加密存储）
    status                   VARCHAR2(10)    DEFAULT '正常', -- 状态（枚举：正常/维护/停用）
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_system_info PRIMARY KEY (system_id)
);

-- ----------------------------------------------------------------------------
-- 2.17 通用代码表（t_code_table）
-- ----------------------------------------------------------------------------
CREATE TABLE t_code_table (
    code_id                  NUMBER          NOT NULL,
    code_type                VARCHAR2(50)    NOT NULL,     -- 代码类型（如completion_status/priority等）
    code_value               VARCHAR2(50)    NOT NULL,     -- 代码值
    code_name                VARCHAR2(100)   NOT NULL,     -- 代码名称
    parent_code              VARCHAR2(50),                 -- 上级代码（树形结构）
    sort_order               NUMBER          DEFAULT 0,    -- 排序号
    status                   VARCHAR2(10)    DEFAULT '正常',
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_code_table PRIMARY KEY (code_id)
);

-- ----------------------------------------------------------------------------
-- 2.18 项目表（t_project）
-- ----------------------------------------------------------------------------
CREATE TABLE t_project (
    project_id               NUMBER          NOT NULL,
    project_name             VARCHAR2(200)   NOT NULL,     -- 项目名称
    project_type             VARCHAR2(50),                 -- 项目类型（枚举：信息化建设/基础设施/管理提升等）
    responsible_dept         VARCHAR2(50),                 -- 责任部门
    responsible_person       VARCHAR2(20),                 -- 责任人
    start_time               DATE,                         -- 项目开始时间
    plan_completion_time     DATE,                         -- 计划完成时间
    actual_completion_time   DATE,                         -- 实际完成时间
    completion_status        VARCHAR2(20)    DEFAULT '进行中', -- 完成状态
    CONSTRAINT pk_project PRIMARY KEY (project_id)
);

-- ----------------------------------------------------------------------------
-- 2.19 项目节点表（t_project_node）
-- ----------------------------------------------------------------------------
CREATE TABLE t_project_node (
    node_id                  NUMBER          NOT NULL,
    project_id               NUMBER          NOT NULL,     -- 关联项目ID
    node_name                VARCHAR2(100),                -- 节点名称
    plan_time                DATE,                         -- 计划完成时间
    actual_time              DATE,                         -- 实际完成时间
    node_status              VARCHAR2(20)    DEFAULT '未开始', -- 节点状态
    CONSTRAINT pk_project_node PRIMARY KEY (node_id),
    CONSTRAINT fk_pn_project FOREIGN KEY (project_id) REFERENCES t_project(project_id)
);

-- ----------------------------------------------------------------------------
-- 2.20 固投节点表（t_fixed_asset_node）
-- ----------------------------------------------------------------------------
CREATE TABLE t_fixed_asset_node (
    node_id                  NUMBER          NOT NULL,
    project_id               NUMBER          NOT NULL,     -- 关联固投项目ID
    node_name                VARCHAR2(100),                -- 节点名称
    plan_time                DATE,                         -- 计划时间
    actual_time              DATE,                         -- 实际时间
    node_status              VARCHAR2(20)    DEFAULT '未开始', -- 节点状态
    CONSTRAINT pk_fa_node PRIMARY KEY (node_id),
    CONSTRAINT fk_fan_project FOREIGN KEY (project_id) REFERENCES t_fixed_asset_project(project_id)
);

-- ----------------------------------------------------------------------------
-- 2.21 操作日志表（t_operation_log）
-- ----------------------------------------------------------------------------
CREATE TABLE t_operation_log (
    log_id                   NUMBER          NOT NULL,
    user_id                  NUMBER,                       -- 操作用户ID
    username                 VARCHAR2(50),                 -- 操作用户名
    operation_type           VARCHAR2(20),                 -- 操作类型（枚举：新增/修改/删除/查询/导入/导出）
    module_name              VARCHAR2(50),                 -- 模块名称
    target_id                VARCHAR2(30),                 -- 操作对象ID
    operation_desc           VARCHAR2(500),                -- 操作描述
    ip_address               VARCHAR2(50),                 -- IP地址
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    CONSTRAINT pk_operation_log PRIMARY KEY (log_id)
);

-- ----------------------------------------------------------------------------
-- 2.22 同步任务表（t_sync_task）
-- ----------------------------------------------------------------------------
CREATE TABLE t_sync_task (
    task_id                  NUMBER          NOT NULL,
    task_name                VARCHAR2(100)   NOT NULL,     -- 任务名称
    source_system            VARCHAR2(50),                 -- 源系统
    target_table             VARCHAR2(50),                 -- 目标表
    sync_type                VARCHAR2(20)    DEFAULT '增量', -- 同步类型（枚举：全量/增量）
    cron_expression          VARCHAR2(50),                 -- Cron表达式
    status                   VARCHAR2(10)    DEFAULT '启用', -- 状态
    last_sync_time           TIMESTAMP,                    -- 最后同步时间
    last_sync_status         VARCHAR2(20),                 -- 最后同步状态
    CONSTRAINT pk_sync_task PRIMARY KEY (task_id)
);

-- ----------------------------------------------------------------------------
-- 2.23 同步日志表（t_sync_log）
-- ----------------------------------------------------------------------------
CREATE TABLE t_sync_log (
    log_id                   NUMBER          NOT NULL,
    task_id                  NUMBER,                       -- 关联同步任务ID
    sync_time                TIMESTAMP,                    -- 同步时间
    sync_type                VARCHAR2(20),                 -- 同步类型
    total_count              NUMBER,                       -- 同步总记录数
    success_count            NUMBER,                       -- 成功数
    fail_count               NUMBER,                       -- 失败数
    fail_reason              VARCHAR2(1000),               -- 失败原因
    duration_seconds         NUMBER,                       -- 执行耗时（秒）
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    CONSTRAINT pk_sync_log PRIMARY KEY (log_id)
);

-- ----------------------------------------------------------------------------
-- 2.24 数据源配置表（t_datasource_config）
-- ----------------------------------------------------------------------------
CREATE TABLE t_datasource_config (
    config_id                NUMBER          NOT NULL,
    config_name              VARCHAR2(100)   NOT NULL,     -- 配置名称
    datasource_type          VARCHAR2(30),                 -- 数据源类型（枚举：Oracle/DM8/MySQL/API/Excel）
    connection_url           VARCHAR2(500),                -- 连接URL
    username                 VARCHAR2(50),                 -- 用户名
    password                 VARCHAR2(200),                -- 密码（加密存储）
    query_sql                VARCHAR2(2000),               -- 查询SQL
    field_mapping            VARCHAR2(2000),               -- 字段映射（JSON格式）
    sync_rule                VARCHAR2(500),                -- 同步规则
    status                   VARCHAR2(10)    DEFAULT '启用',
    create_time              TIMESTAMP       DEFAULT SYSTIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_datasource_config PRIMARY KEY (config_id)
);

-- ============================================================================
-- 第三部分：索引定义
-- ============================================================================

-- 例会数据采集表索引
CREATE INDEX idx_mt_source ON t_meeting_task(task_source_kpi);       -- 按来源查询
CREATE INDEX idx_mt_status ON t_meeting_task(completion_status);     -- 按状态查询
CREATE INDEX idx_mt_deadline ON t_meeting_task(required_completion_time); -- 按截止时间排序
CREATE INDEX idx_mt_dept ON t_meeting_task(responsible_dept);        -- 按部门查询
CREATE INDEX idx_mt_datasource ON t_meeting_task(data_source);       -- 按数据来源筛选

-- 督办事项表索引
CREATE INDEX idx_st_source ON t_supervision_task(supervision_source);
CREATE INDEX idx_st_status ON t_supervision_task(supervision_status);
CREATE INDEX idx_st_deadline ON t_supervision_task(required_completion_time);

-- 开发任务表索引
CREATE INDEX idx_dt_priority ON t_dev_task(priority, plan_completion_time);
CREATE INDEX idx_dt_status ON t_dev_task(requirement_status);
CREATE INDEX idx_dt_source ON t_dev_task(data_source);

-- 例行工作执行记录表索引
CREATE INDEX idx_re_workid_year ON t_routine_work_execution(work_id, year, month);

-- 流程绩效表索引
CREATE INDEX idx_pp_system_time ON t_process_performance(system_source, completion_time);
CREATE INDEX idx_pp_overdue ON t_process_performance(is_overdue);

-- 待办事项表索引
CREATE INDEX idx_todo_source_status ON t_todo_item(todo_source, todo_status);
CREATE INDEX idx_todo_marked ON t_todo_item(is_marked_for_dashboard);
CREATE INDEX idx_todo_create ON t_todo_item(create_time);

-- ============================================================================
-- 第四部分：初始化数据（DML）
-- ============================================================================

-- 部门数据
INSERT INTO t_department VALUES (1, '企管部', 'QG', NULL, NULL, '企管科,信息化科,综合科', 1, '正常', SYSTIMESTAMP, NULL);

-- 角色数据
INSERT INTO t_role VALUES (1, '部门领导', 'DEPT_LEADER', '部门级领导，可查看全部数据', '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_role VALUES (2, '科室负责人', 'SECTION_LEADER', '科室级负责人，可查看本科室数据', '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_role VALUES (3, '综管人员', 'ADMIN', '综合管理人员，可查看全部数据并配置系统', '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_role VALUES (4, '责任人', 'OWNER', '任务责任人，可填报和更新自己负责的任务', '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_role VALUES (5, '管理员', 'SUPER_ADMIN', '系统管理员，拥有全部权限', '正常', SYSTIMESTAMP, NULL);

-- 用户数据
INSERT INTO t_user VALUES (1, 'zhangsan', '张三', 'EMP001', 1, NULL, '企管科科长', '13800138001', 'zhangsan@company.com', '在职', SYSTIMESTAMP, NULL);
INSERT INTO t_user VALUES (2, 'lisi', '李四', 'EMP002', 1, NULL, '信息化科科长', '13800138002', 'lisi@company.com', '在职', SYSTIMESTAMP, NULL);
INSERT INTO t_user VALUES (3, 'wangwu', '王五', 'EMP003', 1, NULL, '开发工程师', '13800138003', 'wangwu@company.com', '在职', SYSTIMESTAMP, NULL);
INSERT INTO t_user VALUES (4, 'admin', '系统管理员', 'ADMIN', 1, NULL, '管理员', '13800138000', 'admin@company.com', '在职', SYSTIMESTAMP, NULL);

-- 用户角色关联
INSERT INTO t_user_role VALUES (1, 1, 1, SYSTIMESTAMP);  -- 张三→部门领导
INSERT INTO t_user_role VALUES (2, 2, 2, SYSTIMESTAMP);  -- 李四→科室负责人
INSERT INTO t_user_role VALUES (3, 3, 4, SYSTIMESTAMP);  -- 王五→责任人
INSERT INTO t_user_role VALUES (4, 4, 5, SYSTIMESTAMP);  -- admin→管理员

-- 系统数据
INSERT INTO t_system_info VALUES (1, 'OA系统', 'OA', 'OA', 'http://oa.company.com', 'http://oa-api.company.com', NULL, '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_system_info VALUES (2, '督办系统', 'DB', '督办', 'http://db.company.com', 'http://db-api.company.com', NULL, '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_system_info VALUES (3, 'IT运维系统', 'IT_OPS', '开发', 'http://itops.company.com', 'http://itops-api.company.com', NULL, '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_system_info VALUES (4, 'Bug反馈系统', 'BUG', '开发', 'http://bug.company.com', 'http://bug-api.company.com', NULL, '正常', SYSTIMESTAMP, NULL);

-- 通用代码数据
INSERT INTO t_code_table VALUES (1, 'completion_status', '已完成', '已完成', NULL, 1, '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_code_table VALUES (2, 'completion_status', '进行中', '进行中', NULL, 2, '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_code_table VALUES (3, 'completion_status', '超期未完', '超期未完', NULL, 3, '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_code_table VALUES (4, 'completion_status', '节点未到', '节点未到', NULL, 4, '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_code_table VALUES (5, 'priority', '高', '高', NULL, 1, '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_code_table VALUES (6, 'priority', '中', '中', NULL, 2, '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_code_table VALUES (7, 'priority', '低', '低', NULL, 3, '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_code_table VALUES (8, 'cycle_type', '日', '日', NULL, 1, '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_code_table VALUES (9, 'cycle_type', '周', '周', NULL, 2, '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_code_table VALUES (10, 'cycle_type', '月', '月', NULL, 3, '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_code_table VALUES (11, 'cycle_type', '季', '季', NULL, 4, '正常', SYSTIMESTAMP, NULL);
INSERT INTO t_code_table VALUES (12, 'cycle_type', '年', '年', NULL, 5, '正常', SYSTIMESTAMP, NULL);

-- 同步任务数据
INSERT INTO t_sync_task VALUES (1, '例会数据ETL', 'OA系统', 't_meeting_task', '增量', '0 2 * * *', '启用', NULL, NULL);
INSERT INTO t_sync_task VALUES (2, '督办数据同步', '督办系统', 't_supervision_task', '全量', '0 2 * * *', '启用', NULL, NULL);
INSERT INTO t_sync_task VALUES (3, '流程日志ETL', '各系统日志', 't_process_performance', '增量', '0 3 * * *', '启用', NULL, NULL);
INSERT INTO t_sync_task VALUES (4, '开发任务同步-IT运维', 'IT运维系统', 't_dev_task', '增量', '0 * * * *', '启用', NULL, NULL);
INSERT INTO t_sync_task VALUES (5, '开发任务同步-Bug反馈', 'Bug反馈系统', 't_dev_task', '增量', '0 * * * *', '启用', NULL, NULL);

COMMIT;

-- ============================================================================
-- 第五部分：SQL视图定义
-- ============================================================================
-- 说明: 视图定义与PRD v1.7中4.4节一致，此处简化引用
-- 完整注释见PRD文档

CREATE OR REPLACE VIEW v_dashboard_overview AS
SELECT 
    (SELECT COUNT(*) FROM t_meeting_task WHERE task_source_kpi='KPI' AND completion_status='已完成') 
     / NULLIF((SELECT COUNT(*) FROM t_meeting_task WHERE task_source_kpi='KPI'), 0) * 100 AS kpi_completion_rate,
    (SELECT COUNT(*) FROM t_project WHERE completion_status='已完成') 
     / NULLIF((SELECT COUNT(*) FROM t_project), 0) * 100 AS project_completion_rate,
    (SELECT AVG(on_time_rate) FROM (
        SELECT SUM(CASE WHEN is_overdue='否' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0) * 100 AS on_time_rate
        FROM t_process_performance WHERE completion_time >= TRUNC(SYSDATE, 'MM') GROUP BY system_source
    )) AS process_efficiency,
    (SELECT COUNT(*) FROM t_supervision_task WHERE supervision_status='已完成') 
     / NULLIF((SELECT COUNT(*) FROM t_supervision_task), 0) * 100 AS supervision_completion_rate,
    (SELECT SUM(completed_investment) FROM t_fixed_asset_project) 
     / NULLIF((SELECT SUM(estimated_investment) FROM t_fixed_asset_project), 0) * 100 AS fixed_asset_completion_rate,
    (SELECT COUNT(*) FROM t_dev_task WHERE dev_status='已完成') 
     / NULLIF((SELECT COUNT(*) FROM t_dev_task), 0) * 100 AS dev_task_completion_rate,
    (SELECT COUNT(*) FROM t_routine_work_execution WHERE execution_status='已完成' AND year=EXTRACT(YEAR FROM SYSDATE))
     / NULLIF((SELECT COUNT(*) FROM t_routine_work_execution WHERE year=EXTRACT(YEAR FROM SYSDATE)), 0) * 100 AS routine_work_completion_rate,
    (SELECT COUNT(*) FROM t_todo_item WHERE todo_status IN ('待处理', '进行中')) AS todo_total_count
FROM dual;

CREATE OR REPLACE VIEW v_kpi_completion AS
SELECT task_id, task_code, task_name, task_target, responsible_dept, responsible_person,
    required_completion_time, completion_status,
    CASE WHEN completion_status='已完成' THEN '🟢'
         WHEN completion_status='进行中' AND required_completion_time >= SYSDATE THEN '🟡'
         WHEN completion_status='超期未完' OR (completion_status='进行中' AND required_completion_time < SYSDATE) THEN '🔴'
         ELSE '⚪' END AS status_indicator,
    CASE WHEN required_completion_time < SYSDATE AND completion_status != '已完成' THEN TRUNC(SYSDATE - required_completion_time) ELSE 0 END AS overdue_days,
    create_time, update_time
FROM t_meeting_task WHERE task_source_kpi IN ('KPI', '年度计划')
ORDER BY CASE completion_status WHEN '超期未完' THEN 1 WHEN '进行中' THEN 2 WHEN '已完成' THEN 3 ELSE 4 END, required_completion_time;

CREATE OR REPLACE VIEW v_process_performance AS
SELECT system_source, COUNT(*) AS total_process_count,
    SUM(CASE WHEN is_overdue='否' THEN 1 ELSE 0 END) AS on_time_count,
    ROUND(SUM(CASE WHEN is_overdue='否' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0) * 100, 2) AS on_time_rate,
    ROUND(AVG(duration_hours), 2) AS avg_duration_hours,
    SUM(CASE WHEN is_overdue='是' THEN 1 ELSE 0 END) AS overdue_count,
    CASE WHEN SUM(CASE WHEN is_overdue='否' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0) * 100 >= 98 THEN '🟢优秀'
         WHEN SUM(CASE WHEN is_overdue='否' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0) * 100 >= 95 THEN '🟡正常'
         ELSE '🔴待优化' END AS system_health
FROM t_process_performance WHERE completion_time >= ADD_MONTHS(TRUNC(SYSDATE, 'MM'), -6)
GROUP BY system_source ORDER BY on_time_rate DESC;

CREATE OR REPLACE VIEW v_supervision_status AS
SELECT supervision_id, supervision_source, supervision_action, implementation_measures,
    required_completion_time, responsible_dept, responsible_leader, supervision_status,
    completion_status, current_progress, actual_completion_time,
    CASE WHEN supervision_status='已完成' AND actual_completion_time <= required_completion_time THEN '是' ELSE '否' END AS is_on_time,
    CASE WHEN required_completion_time < SYSDATE AND supervision_status != '已完成' THEN TRUNC(SYSDATE - required_completion_time) ELSE 0 END AS overdue_days,
    supervision_source AS source_for_group, sync_time, feedback_status
FROM t_supervision_task
ORDER BY CASE supervision_status WHEN '超期未完' THEN 1 WHEN '进行中' THEN 2 WHEN '已完成' THEN 3 ELSE 4 END, required_completion_time;

CREATE OR REPLACE VIEW v_todo_summary AS
SELECT todo_source, COUNT(*) AS total_count,
    SUM(CASE WHEN todo_status='待处理' THEN 1 ELSE 0 END) AS pending_count,
    SUM(CASE WHEN todo_status='进行中' THEN 1 ELSE 0 END) AS in_progress_count,
    SUM(CASE WHEN todo_status='超期' THEN 1 ELSE 0 END) AS overdue_count,
    SUM(CASE WHEN is_marked_for_dashboard='是' THEN 1 ELSE 0 END) AS marked_count,
    ROUND(SUM(CASE WHEN is_marked_for_dashboard='是' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0) * 100, 2) AS mark_rate
FROM t_todo_item WHERE todo_status IN ('待处理', '进行中', '超期')
GROUP BY todo_source ORDER BY total_count DESC;

-- FineReport专用视图
CREATE OR REPLACE VIEW v_fr_dashboard_main AS
SELECT 
    (SELECT kpi_completion_rate FROM v_dashboard_overview) AS kpi_rate,
    (SELECT project_completion_rate FROM v_dashboard_overview) AS project_rate,
    (SELECT process_efficiency FROM v_dashboard_overview) AS process_rate,
    (SELECT supervision_completion_rate FROM v_dashboard_overview) AS supervision_rate,
    (SELECT fixed_asset_completion_rate FROM v_dashboard_overview) AS fixed_asset_rate,
    (SELECT dev_task_completion_rate FROM v_dashboard_overview) AS dev_task_rate,
    (SELECT routine_work_completion_rate FROM v_dashboard_overview) AS routine_work_rate,
    (SELECT todo_total_count FROM v_dashboard_overview) AS todo_count,
    SYSDATE AS data_timestamp,
    TO_CHAR(TRUNC(SYSDATE, 'MM'), 'YYYY-MM') AS current_month,
    TO_CHAR(TRUNC(SYSDATE, 'YYYY'), 'YYYY') AS current_year
FROM dual;

-- ============================================================================
-- 第六部分：物化视图定义
-- ============================================================================

CREATE MATERIALIZED VIEW mv_dashboard_overview
REFRESH COMPLETE ON DEMAND
START WITH SYSDATE
NEXT TRUNC(SYSDATE+1) + 2/24
AS SELECT * FROM v_dashboard_overview;

CREATE MATERIALIZED VIEW mv_process_performance_monthly
REFRESH COMPLETE ON DEMAND
START WITH SYSDATE
NEXT TRUNC(SYSDATE+1) + 3/24
AS SELECT system_source, TO_CHAR(completion_time, 'YYYY-MM') AS month,
    COUNT(*) AS total_count,
    SUM(CASE WHEN is_overdue='否' THEN 1 ELSE 0 END) AS on_time_count,
    ROUND(AVG(duration_hours), 2) AS avg_duration
FROM t_process_performance
GROUP BY system_source, TO_CHAR(completion_time, 'YYYY-MM');

-- ============================================================================
-- 脚本执行完成
-- ============================================================================

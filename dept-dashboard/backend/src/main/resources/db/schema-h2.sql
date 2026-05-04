-- ============================================================================
-- H2 开发数据库 Schema
-- 兼容 Oracle 语法，用于本地开发调试
-- ============================================================================

-- 例会数据采集表
CREATE TABLE IF NOT EXISTS t_meeting_task (
    task_id                  BIGINT          NOT NULL AUTO_INCREMENT,
    task_code                VARCHAR(30)     NOT NULL,
    task_source_kpi          VARCHAR(20),
    task_source              VARCHAR(50),
    task_name                VARCHAR(200)    NOT NULL,
    task_target              VARCHAR(500),
    required_completion_time DATE,
    completion_status        VARCHAR(20)     DEFAULT '进行中',
    current_progress         VARCHAR(1000),
    overdue_reason           VARCHAR(500),
    deliverable              VARCHAR(500),
    risk                     VARCHAR(500),
    countermeasure           VARCHAR(500),
    estimated_completion_time DATE,
    department_section       VARCHAR(50),
    responsible_person       VARCHAR(20),
    responsible_dept         VARCHAR(50),
    responsible_leader       VARCHAR(20),
    task_category            VARCHAR(20),
    is_key_item              VARCHAR(2)      DEFAULT '否',
    reporter                 VARCHAR(20),
    sort_order               INT             DEFAULT 999,
    data_source              VARCHAR(20)     DEFAULT '手工填报',
    sync_time                TIMESTAMP,
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_meeting_task PRIMARY KEY (task_id),
    CONSTRAINT uk_meeting_task_code UNIQUE (task_code)
);

-- 督办事项表
CREATE TABLE IF NOT EXISTS t_supervision_task (
    supervision_id           BIGINT          NOT NULL AUTO_INCREMENT,
    supervision_code         VARCHAR(30)     NOT NULL,
    supervision_source       VARCHAR(30),
    supervision_action       VARCHAR(500)    NOT NULL,
    implementation_measures  VARCHAR(1000),
    required_completion_time DATE,
    responsible_dept         VARCHAR(50),
    responsible_leader       VARCHAR(20),
    responsible_person       VARCHAR(20),
    deliverable              VARCHAR(500),
    supervision_status       VARCHAR(20)     DEFAULT '进行中',
    completion_status        VARCHAR(20),
    current_progress         VARCHAR(1000),
    actual_completion_time   DATE,
    risk                     VARCHAR(500),
    countermeasure           VARCHAR(500),
    estimated_completion_time DATE,
    remark                   VARCHAR(500),
    data_source              VARCHAR(20)     DEFAULT '公司督办看板同步',
    sync_time                TIMESTAMP,
    feedback_status          VARCHAR(20)     DEFAULT '待反馈',
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_supervision_task PRIMARY KEY (supervision_id),
    CONSTRAINT uk_supervision_code UNIQUE (supervision_code)
);

-- 开发任务信息表
CREATE TABLE IF NOT EXISTS t_dev_task (
    task_id                  BIGINT          NOT NULL AUTO_INCREMENT,
    source_code              VARCHAR(30),
    apply_dept               VARCHAR(50),
    applicant                VARCHAR(20),
    requirement_name         VARCHAR(200)    NOT NULL,
    requirement_content      VARCHAR(2000),
    requirement_type         VARCHAR(20),
    analysis_opinion         VARCHAR(500),
    requirement_status       VARCHAR(20)     DEFAULT '需求池',
    dev_status               VARCHAR(20)     DEFAULT '未开始',
    involved_system          VARCHAR(100),
    responsible_person       VARCHAR(20),
    plan_completion_time     DATE,
    estimated_hours          DECIMAL(10,2),
    actual_hours             DECIMAL(10,2),
    priority                 VARCHAR(10)     DEFAULT '中',
    current_task             VARCHAR(200),
    task_node                VARCHAR(100),
    is_dept_control          VARCHAR(2)      DEFAULT '否',
    progress_desc            VARCHAR(500),
    data_source              VARCHAR(30),
    actual_completion_time   DATE,
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    update_time              TIMESTAMP,
    sync_time                TIMESTAMP,
    CONSTRAINT pk_dev_task PRIMARY KEY (task_id)
);

-- 例行工作信息表
CREATE TABLE IF NOT EXISTS t_routine_work (
    work_id                  BIGINT          NOT NULL AUTO_INCREMENT,
    work_code                VARCHAR(30)     NOT NULL,
    department_section       VARCHAR(50),
    work_name                VARCHAR(200)    NOT NULL,
    action_item              VARCHAR(500),
    deliverable              VARCHAR(500),
    cycle_type               VARCHAR(10),
    frequency                VARCHAR(50),
    time_node                DATE,
    completion_status        VARCHAR(20)     DEFAULT '待执行',
    actual_completion_time   DATE,
    responsible_person       VARCHAR(20),
    assistant                VARCHAR(20),
    annual_plan              VARCHAR(100),
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_routine_work PRIMARY KEY (work_id),
    CONSTRAINT uk_routine_work_code UNIQUE (work_code)
);

-- 例行工作执行记录表
CREATE TABLE IF NOT EXISTS t_routine_work_execution (
    execution_id             BIGINT          NOT NULL AUTO_INCREMENT,
    work_id                  BIGINT          NOT NULL,
    department_section       VARCHAR(50),
    work_name                VARCHAR(200),
    action_item              VARCHAR(500),
    plan_completion_time     DATE,
    actual_completion_time   DATE,
    execution_status         VARCHAR(20)     DEFAULT '待执行',
    deliverable              VARCHAR(500),
    responsible_person       VARCHAR(20),
    assistant                VARCHAR(20),
    year                     INT,
    month                    INT,
    cycle_sequence           INT,
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_routine_execution PRIMARY KEY (execution_id)
);

-- 流程绩效表
CREATE TABLE IF NOT EXISTS t_process_performance (
    process_id               BIGINT          NOT NULL AUTO_INCREMENT,
    process_type             VARCHAR(50),
    node_name                VARCHAR(100),
    node_type                VARCHAR(20),
    handler                  VARCHAR(20),
    handler_dept             VARCHAR(50),
    arrive_time              TIMESTAMP,
    start_handle_time        TIMESTAMP,
    completion_time          TIMESTAMP,
    duration_hours           DECIMAL(10,2),
    handle_result            VARCHAR(20),
    handle_opinion           VARCHAR(500),
    is_overdue               VARCHAR(2)      DEFAULT '否',
    overdue_hours            DECIMAL(10,2)   DEFAULT 0,
    system_source            VARCHAR(30),
    collect_time             TIMESTAMP,
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_process_performance PRIMARY KEY (process_id)
);

-- 待办事项表
CREATE TABLE IF NOT EXISTS t_todo_item (
    todo_id                  BIGINT          NOT NULL AUTO_INCREMENT,
    todo_source              VARCHAR(30),
    todo_code                VARCHAR(30),
    todo_title               VARCHAR(200)    NOT NULL,
    todo_type                VARCHAR(20),
    responsible_person       VARCHAR(20),
    responsible_dept         VARCHAR(50),
    deadline                 TIMESTAMP,
    todo_status              VARCHAR(20)     DEFAULT '待处理',
    is_marked_for_dashboard  VARCHAR(2)      DEFAULT '否',
    mark_reason              VARCHAR(500),
    mark_time                TIMESTAMP,
    marker                   VARCHAR(20),
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_todo_item PRIMARY KEY (todo_id)
);

-- 看板标记表
CREATE TABLE IF NOT EXISTS t_dashboard_mark (
    mark_id                  BIGINT          NOT NULL AUTO_INCREMENT,
    mark_type                VARCHAR(30),
    content_source           VARCHAR(50),
    content_id               VARCHAR(30),
    content_type             VARCHAR(20),
    marker                   VARCHAR(20),
    mark_time                TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    mark_reason              VARCHAR(500),
    display_method           VARCHAR(20),
    is_valid                 VARCHAR(2)      DEFAULT '是',
    canceller                VARCHAR(20),
    cancel_time              TIMESTAMP,
    cancel_reason            VARCHAR(500),
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_dashboard_mark PRIMARY KEY (mark_id)
);

-- 工作提示表
CREATE TABLE IF NOT EXISTS t_work_hint (
    hint_id                  BIGINT          NOT NULL AUTO_INCREMENT,
    work_task                VARCHAR(200),
    hint_content             VARCHAR(500),
    time_requirement         VARCHAR(200),
    responsible_dept         VARCHAR(50),
    status                   VARCHAR(20)     DEFAULT '待处理',
    reporter                 VARCHAR(20),
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_work_hint PRIMARY KEY (hint_id)
);

-- 部门表
CREATE TABLE IF NOT EXISTS t_department (
    dept_id                  BIGINT          NOT NULL AUTO_INCREMENT,
    dept_name                VARCHAR(50)     NOT NULL,
    dept_code                VARCHAR(20)     NOT NULL,
    parent_dept_id           BIGINT,
    leader_id                BIGINT,
    section_list             VARCHAR(200),
    sort_order               INT             DEFAULT 0,
    status                   VARCHAR(10)     DEFAULT '正常',
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_department PRIMARY KEY (dept_id)
);

-- 用户表
CREATE TABLE IF NOT EXISTS t_user (
    user_id                  BIGINT          NOT NULL AUTO_INCREMENT,
    username                 VARCHAR(50)     NOT NULL,
    password                 VARCHAR(200)    NOT NULL,
    real_name                VARCHAR(20),
    employee_no              VARCHAR(20),
    dept_id                  BIGINT,
    section_id               BIGINT,
    position                 VARCHAR(50),
    phone                    VARCHAR(20),
    email                    VARCHAR(50),
    status                   VARCHAR(10)     DEFAULT '在职',
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_user PRIMARY KEY (user_id),
    CONSTRAINT uk_user_username UNIQUE (username)
);

-- 角色表
CREATE TABLE IF NOT EXISTS t_role (
    role_id                  BIGINT          NOT NULL AUTO_INCREMENT,
    role_name                VARCHAR(50)     NOT NULL,
    role_code                VARCHAR(20)     NOT NULL,
    description              VARCHAR(200),
    status                   VARCHAR(10)     DEFAULT '正常',
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_role PRIMARY KEY (role_id)
);

-- 用户角色关联表
CREATE TABLE IF NOT EXISTS t_user_role (
    id                       BIGINT          NOT NULL AUTO_INCREMENT,
    user_id                  BIGINT          NOT NULL,
    role_id                  BIGINT          NOT NULL,
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_user_role PRIMARY KEY (id)
);

-- 系统表
CREATE TABLE IF NOT EXISTS t_system_info (
    system_id                BIGINT          NOT NULL AUTO_INCREMENT,
    system_name              VARCHAR(50)     NOT NULL,
    system_code              VARCHAR(20)     NOT NULL,
    system_type              VARCHAR(20),
    system_url               VARCHAR(200),
    api_url                  VARCHAR(200),
    api_key                  VARCHAR(200),
    status                   VARCHAR(10)     DEFAULT '正常',
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_system_info PRIMARY KEY (system_id)
);

-- 通用代码表
CREATE TABLE IF NOT EXISTS t_code_table (
    code_id                  BIGINT          NOT NULL AUTO_INCREMENT,
    code_type                VARCHAR(50)     NOT NULL,
    code_value               VARCHAR(50)     NOT NULL,
    code_name                VARCHAR(100)    NOT NULL,
    parent_code              VARCHAR(50),
    sort_order               INT             DEFAULT 0,
    status                   VARCHAR(10)     DEFAULT '正常',
    create_time              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    update_time              TIMESTAMP,
    CONSTRAINT pk_code_table PRIMARY KEY (code_id)
);

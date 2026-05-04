-- ============================================================================
-- H2 开发数据库初始化数据
-- ============================================================================

-- 部门数据
INSERT INTO t_department (dept_id, dept_name, dept_code, sort_order) VALUES (1, '信息技术部', 'IT', 1);
INSERT INTO t_department (dept_id, dept_name, dept_code, sort_order) VALUES (2, '企管部', 'QM', 2);

-- 用户数据（密码: admin123 的BCrypt加密）
INSERT INTO t_user (user_id, username, password, real_name, dept_id, status) VALUES (1, 'admin', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '管理员', 1, '在职');
INSERT INTO t_user (user_id, username, password, real_name, dept_id, status) VALUES (2, 'zhangsan', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', '张三', 1, '在职');

-- 角色数据
INSERT INTO t_role (role_id, role_name, role_code, description) VALUES (1, '管理员', 'ADMIN', '系统管理员');
INSERT INTO t_role (role_id, role_name, role_code, description) VALUES (2, '部门领导', 'DEPT_LEADER', '部门领导');
INSERT INTO t_role (role_id, role_name, role_code, description) VALUES (3, '综管人员', 'DEPT_ADMIN', '部门综合管理员');

-- 用户角色关联
INSERT INTO t_user_role (id, user_id, role_id) VALUES (1, 1, 1);
INSERT INTO t_user_role (id, user_id, role_id) VALUES (2, 2, 2);

-- 系统数据
INSERT INTO t_system_info (system_id, system_name, system_code, system_type) VALUES (1, 'OA办公系统', 'OA', 'OA');
INSERT INTO t_system_info (system_id, system_name, system_code, system_type) VALUES (2, '督办系统', 'DB', '督办');
INSERT INTO t_system_info (system_id, system_name, system_code, system_type) VALUES (3, 'IT运维系统', 'IT_OPS', '开发');
INSERT INTO t_system_info (system_id, system_name, system_code, system_type) VALUES (4, 'DevOps平台', 'DEVOPS', '开发');

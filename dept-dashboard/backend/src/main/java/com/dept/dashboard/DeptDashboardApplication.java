package com.dept.dashboard;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableScheduling;

/**
 * 部门数字看板 - 应用启动类
 * <p>
 * 技术栈：Spring Boot 3.2 + MyBatis-Plus + JWT + Redis
 * 数据库：Oracle 11g / 达梦DM8（开发环境使用H2内存数据库）
 * </p>
 *
 * @author dept-dashboard
 * @since 0.1.0
 */
@SpringBootApplication
@MapperScan("com.dept.dashboard.mapper")
@EnableScheduling
public class DeptDashboardApplication {

    public static void main(String[] args) {
        SpringApplication.run(DeptDashboardApplication.class, args);
    }
}

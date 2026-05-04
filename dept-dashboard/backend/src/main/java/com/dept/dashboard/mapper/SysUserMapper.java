package com.dept.dashboard.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dept.dashboard.entity.SysUser;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

/**
 * 用户表 Mapper接口
 */
@Mapper
public interface SysUserMapper extends BaseMapper<SysUser> {

    /**
     * 查询用户的角色编码列表
     */
    @Select("SELECT r.role_code FROM t_user_role ur " +
            "JOIN t_role r ON ur.role_id = r.role_id " +
            "WHERE ur.user_id = #{userId}")
    List<String> selectRoleCodesByUserId(Long userId);
}

package com.dept.dashboard.service.impl;

import com.dept.dashboard.common.ResultCode;
import com.dept.dashboard.dto.LoginRequest;
import com.dept.dashboard.dto.LoginResponse;
import com.dept.dashboard.entity.SysDept;
import com.dept.dashboard.entity.SysUser;
import com.dept.dashboard.exception.BusinessException;
import com.dept.dashboard.mapper.SysDeptMapper;
import com.dept.dashboard.mapper.SysUserMapper;
import com.dept.dashboard.security.JwtTokenProvider;
import com.dept.dashboard.service.AuthService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 认证服务实现
 */
@Service
@RequiredArgsConstructor
public class AuthServiceImpl implements AuthService {

    private final SysUserMapper userMapper;
    private final SysDeptMapper deptMapper;
    private final PasswordEncoder passwordEncoder;
    private final JwtTokenProvider jwtTokenProvider;

    @Override
    public LoginResponse login(LoginRequest request) {
        // 1. 根据用户名查询用户
        SysUser user = userMapper.selectOne(
            new com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper<SysUser>()
                .eq(SysUser::getUsername, request.getUsername())
        );

        if (user == null) {
            throw new BusinessException(ResultCode.USER_NOT_FOUND);
        }

        // 2. 校验密码
        if (!passwordEncoder.matches(request.getPassword(), user.getPassword())) {
            throw new BusinessException(ResultCode.PASSWORD_ERROR);
        }

        // 3. 查询角色
        List<String> roles = userMapper.selectRoleCodesByUserId(user.getUserId());

        // 4. 生成Token
        String token = jwtTokenProvider.generateToken(
            user.getUserId(), user.getUsername(), String.join(",", roles)
        );

        // 5. 查询部门名称
        String deptName = null;
        if (user.getDeptId() != null) {
            SysDept dept = deptMapper.selectById(user.getDeptId());
            if (dept != null) {
                deptName = dept.getDeptName();
            }
        }

        // 6. 构造响应
        LoginResponse response = new LoginResponse();
        response.setToken(token);
        response.setUserId(user.getUserId());
        response.setUsername(user.getUsername());
        response.setRealName(user.getRealName());
        response.setDeptId(user.getDeptId());
        response.setDeptName(deptName);
        response.setRoles(roles);

        return response;
    }
}

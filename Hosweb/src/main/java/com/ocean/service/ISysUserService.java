package com.ocean.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.ocean.dto.UserAuthRequest;
import com.ocean.dto.UserRegisterRequest;
import com.ocean.entity.SysUser;
import com.ocean.vo.ResponseData;

public interface ISysUserService extends IService<SysUser> {
    ResponseData login(UserAuthRequest request);

    ResponseData registerByPhone(UserAuthRequest request);

    ResponseData register(UserRegisterRequest request);
}

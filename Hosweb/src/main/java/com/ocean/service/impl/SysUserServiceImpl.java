package com.ocean.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ocean.dto.UserAuthRequest;
import com.ocean.dto.UserRegisterRequest;
import com.ocean.entity.SysUser;
import com.ocean.mapper.SysUserMapper;
import com.ocean.service.ISysUserService;
import com.ocean.util.PasswordUtil;
import com.ocean.util.RegistrationValidator;
import com.ocean.vo.ResponseData;
import com.ocean.vo.UserRegisterResponse;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;

@Service
public class SysUserServiceImpl extends ServiceImpl<SysUserMapper, SysUser> implements ISysUserService {
    @Override
    public ResponseData login(UserAuthRequest request) {
        String validationMessage = validateLoginRequest(request);
        if (validationMessage != null) {
            return ResponseData.fail(100400, validationMessage);
        }

        SysUser user = getOne(new LambdaQueryWrapper<SysUser>().eq(SysUser::getPhone, request.getPhone().trim()), false);
        if (user == null || user.getSalt() == null || user.getPassword() == null) {
            return ResponseData.fail(100401, "\u624b\u673a\u53f7\u6216\u5bc6\u7801\u9519\u8bef");
        }

        String encryptedPassword = PasswordUtil.encryptPassword(request.getPassword(), user.getSalt());
        if (!encryptedPassword.equals(user.getPassword()) && !request.getPassword().equals(user.getPassword())) {
            return ResponseData.fail(100401, "\u624b\u673a\u53f7\u6216\u5bc6\u7801\u9519\u8bef");
        }

        return ResponseData.success(new UserRegisterResponse(user.getUserId(), user.getName(), user.getPhone()));
    }

    @Override
    @Transactional
    public ResponseData registerByPhone(UserAuthRequest request) {
        String validationMessage = validateRegisterAuthRequest(request);
        if (validationMessage != null) {
            return ResponseData.fail(100400, validationMessage);
        }

        String phone = request.getPhone().trim();
        if (existsByPhone(phone)) {
            return ResponseData.fail(100409, "\u624b\u673a\u53f7\u5df2\u6ce8\u518c");
        }

        SysUser user = new SysUser();
        user.setPhone(phone);

        String salt = PasswordUtil.generateSalt();
        user.setSalt(salt);
        user.setPassword(PasswordUtil.encryptPassword(request.getPassword(), salt));

        LocalDateTime now = LocalDateTime.now();
        user.setCreateTime(now);
        user.setUpdateTime(now);

        try {
            boolean saved = save(user);
            if (!saved) {
                return ResponseData.createFail("\u6ce8\u518c\u5931\u8d25");
            }
        } catch (DuplicateKeyException e) {
            return ResponseData.fail(100409, "\u624b\u673a\u53f7\u5df2\u6ce8\u518c");
        }

        return ResponseData.success(new UserRegisterResponse(user.getUserId(), user.getName(), user.getPhone()));
    }

    @Override
    @Transactional
    public ResponseData register(UserRegisterRequest request) {
        String validationMessage = RegistrationValidator.validate(request);
        if (validationMessage != null) {
            return ResponseData.fail(100400, validationMessage);
        }

        String phone = request.getPhone().trim();
        String idCard = request.getIdCard().trim().toUpperCase();
        String email = normalizeNullable(request.getEmail());

        if (existsByPhone(phone)) {
            return ResponseData.fail(100409, "\u624b\u673a\u53f7\u5df2\u6ce8\u518c");
        }
        if (existsByIdCard(idCard)) {
            return ResponseData.fail(100409, "\u8eab\u4efd\u8bc1\u53f7\u5df2\u6ce8\u518c");
        }
        if (email != null && existsByEmail(email)) {
            return ResponseData.fail(100409, "\u90ae\u7bb1\u5df2\u6ce8\u518c");
        }

        SysUser user = new SysUser();
        user.setName(request.getName().trim());
        user.setGender(request.getGender());
        user.setIdCard(idCard);
        user.setPhone(phone);
        user.setEmail(email);
        user.setAvatar(normalizeNullable(request.getAvatar()));
        user.setNativePlace(normalizeNullable(request.getNativePlace()));
        user.setCity(normalizeNullable(request.getCity()));
        user.setAddress(normalizeNullable(request.getAddress()));

        String salt = PasswordUtil.generateSalt();
        user.setSalt(salt);
        user.setPassword(PasswordUtil.encryptPassword(request.getPassword(), salt));

        LocalDateTime now = LocalDateTime.now();
        user.setCreateTime(now);
        user.setUpdateTime(now);

        try {
            boolean saved = save(user);
            if (!saved) {
                return ResponseData.createFail("\u6ce8\u518c\u5931\u8d25");
            }
        } catch (DuplicateKeyException e) {
            return ResponseData.fail(100409, "\u624b\u673a\u53f7\u3001\u8eab\u4efd\u8bc1\u53f7\u6216\u90ae\u7bb1\u5df2\u88ab\u6ce8\u518c");
        }

        return ResponseData.success(new UserRegisterResponse(user.getUserId(), user.getName(), user.getPhone()));
    }

    private boolean existsByPhone(String phone) {
        return exists(new LambdaQueryWrapper<SysUser>().eq(SysUser::getPhone, phone));
    }

    private boolean existsByIdCard(String idCard) {
        return exists(new LambdaQueryWrapper<SysUser>().eq(SysUser::getIdCard, idCard));
    }

    private boolean existsByEmail(String email) {
        return exists(new LambdaQueryWrapper<SysUser>().eq(SysUser::getEmail, email));
    }

    private String validateLoginRequest(UserAuthRequest request) {
        if (request == null) {
            return "\u8bf7\u6c42\u53c2\u6570\u4e0d\u80fd\u4e3a\u7a7a";
        }
        if (!RegistrationValidator.isValidPhone(request.getPhone())) {
            return "\u624b\u673a\u53f7\u9700\u4e3a\u4e2d\u56fd\u5927\u964611\u4f4d\u53f7\u7801";
        }
        if (request.getPassword() == null || request.getPassword().isEmpty()) {
            return "\u5bc6\u7801\u4e0d\u80fd\u4e3a\u7a7a";
        }
        return null;
    }

    private String validateRegisterAuthRequest(UserAuthRequest request) {
        if (request == null) {
            return "\u8bf7\u6c42\u53c2\u6570\u4e0d\u80fd\u4e3a\u7a7a";
        }
        if (!RegistrationValidator.isValidPhone(request.getPhone())) {
            return "\u624b\u673a\u53f7\u9700\u4e3a\u4e2d\u56fd\u5927\u964611\u4f4d\u53f7\u7801";
        }
        return RegistrationValidator.validatePassword(request.getPassword(), request.getPassword());
    }

    private String normalizeNullable(String value) {
        if (value == null || value.trim().isEmpty()) {
            return null;
        }
        return value.trim();
    }
}

package com.ocean.controller;

import com.ocean.dto.UserAuthRequest;
import com.ocean.dto.UserProfileUpdateRequest;
import com.ocean.dto.UserRegisterRequest;
import com.ocean.entity.SysUser;
import com.ocean.service.ISysUserService;
import com.ocean.vo.ResponseData;
import com.ocean.vo.UserInfoResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("api/user")
public class SysUserController {
    private static final String LOGIN_USER_ID = "LOGIN_USER_ID";

    @Autowired
    private ISysUserService sysUserService;

    @PostMapping("login")
    public ResponseData login(@RequestBody UserAuthRequest request, HttpSession session) {
        ResponseData responseData = sysUserService.login(request);
        bindLoginSession(responseData, request, session);
        return responseData;
    }

    @PostMapping("register")
    public ResponseData register(@RequestBody UserAuthRequest request, HttpSession session) {
        ResponseData responseData = sysUserService.registerByPhone(request);
        bindLoginSession(responseData, request, session);
        return responseData;
    }

    @PostMapping("register/full")
    public ResponseData registerFull(@RequestBody UserRegisterRequest request, HttpSession session) {
        ResponseData responseData = sysUserService.register(request);
        bindLoginSession(responseData, request == null ? null : request.getPhone(), session);
        return responseData;
    }

    @GetMapping("info")
    public ResponseData info(HttpServletRequest request) {
        SysUser user = getCurrentUser(request);
        if (user == null) {
            return ResponseData.fail(100401, "用户未登录");
        }

        UserInfoResponse userInfo = new UserInfoResponse(
                user.getName(),
                formatGender(user.getGender()),
                user.getIdCard(),
                user.getPhone(),
                user.getAddress()
        );
        return ResponseData.success(userInfo);
    }

    @GetMapping("checkIdCard")
    public ResponseData checkIdCard(@RequestParam String idCard, HttpServletRequest request) {
        SysUser currentUser = getCurrentUser(request);
        if (currentUser == null) {
            return ResponseData.fail(100401, "用户未登录");
        }

        String normalizedIdCard = normalize(idCard);
        boolean exists = normalizedIdCard != null && existsOtherUserByIdCard(normalizedIdCard, currentUser.getUserId());

        ResponseData responseData = ResponseData.success(Map.of("exists", exists));
        responseData.setMessage("");
        return responseData;
    }

    @PostMapping("update")
    public ResponseData updateProfile(@RequestBody UserProfileUpdateRequest updateRequest, HttpServletRequest request) {
        SysUser currentUser = getCurrentUser(request);
        if (currentUser == null) {
            return ResponseData.fail(100401, "用户未登录");
        }
        if (updateRequest == null) {
            return ResponseData.fail(100400, "请求参数不能为空");
        }

        String phone = normalize(updateRequest.getPhone());
        String idCard = normalize(updateRequest.getIdCard());
        String name = normalize(updateRequest.getName());
        Integer gender = updateRequest.getGender();
        if (name == null) {
            return ResponseData.fail(100400, "姓名不能为空");
        }
        if (gender == null || (gender != 1 && gender != 2)) {
            return ResponseData.fail(100400, "性别只能为1或2");
        }
        if (phone == null) {
            return ResponseData.fail(100400, "手机号不能为空");
        }
        if (idCard == null) {
            return ResponseData.fail(100400, "身份证号不能为空");
        }

        if (existsOtherUserByPhone(phone, currentUser.getUserId())) {
            return ResponseData.fail(100409, "手机号已被其他用户使用");
        }
        if (existsOtherUserByIdCard(idCard, currentUser.getUserId())) {
            return ResponseData.fail(100409, "身份证号已被其他用户使用");
        }

        SysUser user = new SysUser();
        user.setUserId(currentUser.getUserId());
        user.setName(name);
        user.setGender(gender);
        user.setIdCard(idCard);
        user.setPhone(phone);
        user.setAddress(normalize(updateRequest.getAddress()));
        user.setUpdateTime(LocalDateTime.now());

        try {
            boolean updated = sysUserService.updateById(user);
            return updated ? ResponseData.success() : ResponseData.modifyFail("修改失败");
        } catch (DuplicateKeyException e) {
            return ResponseData.fail(100409, "手机号或身份证号已被使用");
        }
    }

    @GetMapping("list")
    public ResponseData queryList() {
        List<SysUser> list = sysUserService.list();
        return ResponseData.success(list);
    }

    @GetMapping("{id:\\d+}")
    public ResponseData getById(@PathVariable Integer id) {
        SysUser user = sysUserService.getById(id);
        return user != null ? ResponseData.success(user) : ResponseData.createFail("用户不存在");
    }

    @PostMapping
    public ResponseData add(@RequestBody SysUser sysUser) {
        boolean result = sysUserService.save(sysUser);
        return result ? ResponseData.success() : ResponseData.createFail("添加失败");
    }

    @PutMapping
    public ResponseData update(@RequestBody SysUser sysUser) {
        boolean result = sysUserService.updateById(sysUser);
        return result ? ResponseData.success() : ResponseData.modifyFail("修改失败");
    }

    @DeleteMapping("{id:\\d+}")
    public ResponseData delete(@PathVariable Integer id) {
        boolean result = sysUserService.removeById(id);
        return result ? ResponseData.success() : ResponseData.deleteFail("删除失败");
    }

    private SysUser getCurrentUser(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute(LOGIN_USER_ID) == null) {
            return null;
        }

        Integer userId = (Integer) session.getAttribute(LOGIN_USER_ID);
        SysUser user = sysUserService.getById(userId);
        if (user == null) {
            session.removeAttribute(LOGIN_USER_ID);
        }
        return user;
    }

    private void bindLoginSession(ResponseData responseData, UserAuthRequest request, HttpSession session) {
        bindLoginSession(responseData, request == null ? null : request.getPhone(), session);
    }

    private void bindLoginSession(ResponseData responseData, String phone, HttpSession session) {
        if (responseData.getCode() != 200 || phone == null) {
            return;
        }

        SysUser user = sysUserService.lambdaQuery()
                .eq(SysUser::getPhone, phone.trim())
                .one();
        if (user != null && user.getUserId() != null) {
            session.setAttribute(LOGIN_USER_ID, user.getUserId());
        }
    }

    private boolean existsOtherUserByPhone(String phone, Integer currentUserId) {
        return sysUserService.lambdaQuery()
                .eq(SysUser::getPhone, phone)
                .ne(SysUser::getUserId, currentUserId)
                .exists();
    }

    private boolean existsOtherUserByIdCard(String idCard, Integer currentUserId) {
        return sysUserService.lambdaQuery()
                .eq(SysUser::getIdCard, idCard)
                .ne(SysUser::getUserId, currentUserId)
                .exists();
    }

    private String normalize(String value) {
        if (value == null || value.trim().isEmpty()) {
            return null;
        }
        return value.trim();
    }

    private String formatGender(Integer gender) {
        if (gender == null) {
            return null;
        }
        if (gender == 1) {
            return "男";
        }
        if (gender == 2) {
            return "女";
        }
        return "未知";
    }
}

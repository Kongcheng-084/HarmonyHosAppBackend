package com.ocean.controller;

import com.ocean.dto.AppointmentCreateRequest;
import com.ocean.entity.Appointment;
import com.ocean.service.IAppointmentService;
import com.ocean.vo.AppointmentRecordResponse;
import com.ocean.vo.ResponseData;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping({"his/appointment", "api/appointment"})
public class AppointmentController {
    private static final String LOGIN_USER_ID = "LOGIN_USER_ID";

    @Autowired
    private IAppointmentService appointmentService;

    @GetMapping("list")
    public ResponseData queryList(HttpServletRequest request) {
        if (request.getRequestURI().startsWith("/api/")) {
            Integer userId = getLoginUserId(request);
            if (userId == null) {
                return ResponseData.fail(100401, "用户未登录");
            }
            List<AppointmentRecordResponse> records = appointmentService.queryAppointmentRecords(userId, false);
            return ResponseData.success(records);
        }

        List<Appointment> list = appointmentService.list();
        return ResponseData.success(list);
    }

    @GetMapping("history")
    public ResponseData queryHistory(HttpServletRequest request) {
        Integer userId = getLoginUserId(request);
        if (userId == null) {
            return ResponseData.fail(100401, "用户未登录");
        }
        List<AppointmentRecordResponse> records = appointmentService.queryAppointmentRecords(userId, true);
        return ResponseData.success(records);
    }

    @GetMapping("{id:\\d+}")
    public ResponseData getById(@PathVariable Integer id) {
        Appointment appointment = appointmentService.getById(id);
        return appointment != null ? ResponseData.success(appointment) : ResponseData.createFail("预约记录不存在");
    }

    @PostMapping
    public ResponseData create(@RequestBody AppointmentCreateRequest request, HttpServletRequest servletRequest) {
        Integer userId = getLoginUserId(servletRequest);
        if (userId == null) {
            return ResponseData.fail(100401, "用户未登录");
        }
        return appointmentService.createAppointment(userId, request);
    }

    @PutMapping
    public ResponseData update(@RequestBody Appointment appointment) {
        boolean result = appointmentService.updateById(appointment);
        return result ? ResponseData.success() : ResponseData.modifyFail("修改失败");
    }

    @DeleteMapping("{id:\\d+}")
    public ResponseData delete(@PathVariable Integer id) {
        boolean result = appointmentService.removeById(id);
        return result ? ResponseData.success() : ResponseData.deleteFail("删除失败");
    }

    private Integer getLoginUserId(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute(LOGIN_USER_ID) == null) {
            return null;
        }
        return (Integer) session.getAttribute(LOGIN_USER_ID);
    }
}

package com.ocean.controller;

import com.ocean.dto.PatientCreateRequest;
import com.ocean.entity.Appointment;
import com.ocean.entity.Patient;
import com.ocean.service.IAppointmentService;
import com.ocean.service.IPatientService;
import com.ocean.vo.PatientListResponse;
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
import java.util.stream.Collectors;

@RestController
@RequestMapping({"his/patient", "api/patient"})
public class PatientController {
    private static final String LOGIN_USER_ID = "LOGIN_USER_ID";

    @Autowired
    private IPatientService patientService;

    @Autowired
    private IAppointmentService appointmentService;

    @GetMapping("list")
    public ResponseData queryList(HttpServletRequest request) {
        Integer userId = getLoginUserId(request);
        if (userId == null && request.getRequestURI().startsWith("/api/")) {
            return ResponseData.fail(100401, "用户未登录");
        }

        List<Patient> list = userId == null
                ? patientService.list()
                : patientService.lambdaQuery().eq(Patient::getUserId, userId).list();
        List<PatientListResponse> result = list.stream()
                .map(patient -> new PatientListResponse(
                        patient.getPatientId(),
                        patient.getName(),
                        patient.getGender(),
                        patient.getIdCard(),
                        patient.getPhone(),
                        patient.getRelationship()
                ))
                .collect(Collectors.toList());
        return ResponseData.success(result);
    }

    @PostMapping("add")
    public ResponseData addPatient(@RequestBody PatientCreateRequest request, HttpServletRequest servletRequest) {
        Integer userId = getLoginUserId(servletRequest);
        if (userId == null) {
            return ResponseData.fail(100401, "用户未登录");
        }

        String validationMessage = validateCreateRequest(request);
        if (validationMessage != null) {
            return ResponseData.fail(100400, validationMessage);
        }

        Patient patient = new Patient();
        patient.setName(request.getName().trim());
        patient.setGender(request.getGender());
        patient.setIdCard(request.getIdCard().trim());
        patient.setPhone(request.getPhone().trim());
        patient.setUserId(userId);
        patient.setRelationship(request.getRelationship());

        boolean saved = patientService.save(patient);
        return saved ? ResponseData.success() : ResponseData.createFail("添加失败");
    }

    @GetMapping("{id:\\d+}")
    public ResponseData getById(@PathVariable Integer id) {
        Patient patient = patientService.getById(id);
        return patient != null ? ResponseData.success(patient) : ResponseData.createFail("就诊人不存在");
    }

    @PostMapping
    public ResponseData add(@RequestBody Patient patient) {
        boolean result = patientService.save(patient);
        return result ? ResponseData.success() : ResponseData.createFail("添加失败");
    }

    @PutMapping
    public ResponseData update(@RequestBody Patient patient) {
        boolean result = patientService.updateById(patient);
        return result ? ResponseData.success() : ResponseData.modifyFail("修改失败");
    }

    @DeleteMapping("{patientId:\\d+}")
    public ResponseData delete(@PathVariable Integer patientId, HttpServletRequest request) {
        if (!request.getRequestURI().startsWith("/api/")) {
            boolean result = patientService.removeById(patientId);
            return result ? ResponseData.success() : ResponseData.deleteFail("删除失败");
        }

        Integer userId = getLoginUserId(request);
        if (userId == null) {
            return ResponseData.fail(100401, "用户未登录");
        }

        Patient patient = patientService.getById(patientId);
        if (patient == null || !userId.equals(patient.getUserId())) {
            return ResponseData.fail(100403, "就诊人不存在或不属于当前用户");
        }

        boolean hasActiveAppointment = appointmentService.lambdaQuery()
                .eq(Appointment::getPatientId, patientId)
                .eq(Appointment::getUserId, userId)
                .eq(Appointment::getStatus, 1)
                .exists();
        if (hasActiveAppointment) {
            return ResponseData.fail(400, "该就诊人有未完成预约，无法删除");
        }

        boolean result = patientService.removeById(patientId);
        if (!result) {
            return ResponseData.deleteFail("删除失败");
        }
        ResponseData responseData = ResponseData.success();
        responseData.setMessage("删除成功");
        return responseData;
    }

    private String validateCreateRequest(PatientCreateRequest request) {
        if (request == null) {
            return "请求参数不能为空";
        }
        if (request.getName() == null || request.getName().trim().isEmpty()) {
            return "姓名不能为空";
        }
        if (request.getGender() == null || (request.getGender() != 1 && request.getGender() != 2)) {
            return "性别只能为1或2";
        }
        if (request.getIdCard() == null || request.getIdCard().trim().isEmpty()) {
            return "身份证号不能为空";
        }
        if (request.getPhone() == null || request.getPhone().trim().isEmpty()) {
            return "手机号不能为空";
        }
        if (request.getRelationship() == null || request.getRelationship() < 1 || request.getRelationship() > 5) {
            return "关系只能为1到5";
        }
        return null;
    }

    private Integer getLoginUserId(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute(LOGIN_USER_ID) == null) {
            return null;
        }
        return (Integer) session.getAttribute(LOGIN_USER_ID);
    }
}

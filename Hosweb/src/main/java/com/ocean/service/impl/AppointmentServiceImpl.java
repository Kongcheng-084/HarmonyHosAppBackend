package com.ocean.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ocean.dto.AppointmentCreateRequest;
import com.ocean.entity.Appointment;
import com.ocean.entity.Doctor;
import com.ocean.entity.Patient;
import com.ocean.entity.ScheduleInstance;
import com.ocean.mapper.AppointmentMapper;
import com.ocean.service.IAppointmentService;
import com.ocean.service.IDoctorService;
import com.ocean.service.IPatientService;
import com.ocean.service.IScheduleInstanceService;
import com.ocean.vo.AppointmentCreateResponse;
import com.ocean.vo.AppointmentRecordResponse;
import com.ocean.vo.ResponseData;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

@Service
public class AppointmentServiceImpl extends ServiceImpl<AppointmentMapper, Appointment> implements IAppointmentService {
    private static final DateTimeFormatter VISIT_TIME_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

    @Autowired
    private IPatientService patientService;

    @Autowired
    private IScheduleInstanceService scheduleInstanceService;

    @Autowired
    private IDoctorService doctorService;

    @Override
    public List<AppointmentRecordResponse> queryAppointmentRecords(Integer userId, boolean historyOnly) {
        return baseMapper.selectAppointmentRecords(userId, historyOnly);
    }

    @Override
    @Transactional
    public ResponseData createAppointment(Integer userId, AppointmentCreateRequest request) {
        if (userId == null) {
            return ResponseData.fail(100401, "用户未登录");
        }
        if (request == null || request.getScheduleId() == null || request.getPatientId() == null) {
            return ResponseData.fail(100400, "缺少预约参数");
        }

        Patient patient = patientService.getById(request.getPatientId());
        if (patient == null || !userId.equals(patient.getUserId())) {
            return ResponseData.fail(100403, "就诊人不存在或不属于当前用户");
        }

        ScheduleInstance schedule = scheduleInstanceService.getById(request.getScheduleId());
        if (schedule == null || Integer.valueOf(1).equals(schedule.getDeleted())) {
            return ResponseData.createFail("排班不存在");
        }

        Doctor doctor = doctorService.getById(schedule.getDoctorId());
        if (doctor == null) {
            return ResponseData.createFail("医生不存在");
        }

        boolean duplicated = exists(new LambdaQueryWrapper<Appointment>()
                .eq(Appointment::getUserId, userId)
                .eq(Appointment::getPatientId, request.getPatientId())
                .eq(Appointment::getScheduleId, request.getScheduleId())
                .eq(Appointment::getStatus, 1));
        if (duplicated) {
            return ResponseData.fail(100409, "该就诊人已预约此时间段");
        }

        boolean deducted = scheduleInstanceService.lambdaUpdate()
                .eq(ScheduleInstance::getInstanceId, request.getScheduleId())
                .eq(ScheduleInstance::getDeleted, 0)
                .gt(ScheduleInstance::getRemainCount, 0)
                .setSql("remain_count = remain_count - 1")
                .update();
        if (!deducted) {
            return ResponseData.fail(100409, "当前排班已无剩余号源");
        }

        int appointmentType = doctor.getTitleLevel() != null && doctor.getTitleLevel() >= 3 ? 2 : 1;
        String appointmentNo = String.format("%03d", count() + 1);
        LocalDateTime visitTime = resolveVisitTime(schedule);

        Appointment appointment = new Appointment();
        appointment.setCreateTime(LocalDateTime.now());
        appointment.setUserId(userId);
        appointment.setPatientId(patient.getPatientId());
        appointment.setDeptId(schedule.getDeptId());
        appointment.setAppointmentType(appointmentType);
        appointment.setDoctorId(schedule.getDoctorId());
        appointment.setVisitTime(visitTime);
        appointment.setStatus(1);
        appointment.setScheduleId(schedule.getInstanceId());
        appointment.setAppointmentNo(appointmentNo);

        boolean saved = save(appointment);
        if (!saved) {
            throw new IllegalStateException("预约记录保存失败");
        }

        ResponseData responseData = ResponseData.success(
                new AppointmentCreateResponse(appointmentNo, visitTime.format(VISIT_TIME_FORMATTER))
        );
        responseData.setMessage("预约成功");
        return responseData;
    }

    private LocalDateTime resolveVisitTime(ScheduleInstance schedule) {
        LocalDateTime scheduleDate = schedule.getScheduleDate();
        if (scheduleDate == null) {
            return LocalDateTime.now();
        }
        LocalTime startTime = LocalTime.MIDNIGHT;
        String timePeriod = schedule.getTimePeriod();
        if (timePeriod != null && timePeriod.length() >= 5) {
            startTime = LocalTime.parse(timePeriod.substring(0, 5));
        }
        return scheduleDate.toLocalDate().atTime(startTime);
    }
}

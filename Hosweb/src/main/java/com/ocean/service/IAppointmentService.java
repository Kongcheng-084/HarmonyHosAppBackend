package com.ocean.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.ocean.dto.AppointmentCreateRequest;
import com.ocean.entity.Appointment;
import com.ocean.vo.AppointmentRecordResponse;
import com.ocean.vo.ResponseData;

import java.util.List;

public interface IAppointmentService extends IService<Appointment> {
    ResponseData createAppointment(Integer userId, AppointmentCreateRequest request);

    List<AppointmentRecordResponse> queryAppointmentRecords(Integer userId, boolean historyOnly);
}

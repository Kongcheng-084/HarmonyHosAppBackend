package com.ocean.dto;

import lombok.Data;

@Data
public class AppointmentCreateRequest {
    private Integer scheduleId;
    private Integer patientId;
}

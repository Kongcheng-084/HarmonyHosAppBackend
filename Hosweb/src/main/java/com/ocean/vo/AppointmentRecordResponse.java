package com.ocean.vo;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class AppointmentRecordResponse {
    private Integer appointmentId;
    private String appointmentNo;
    private String deptName;
    private String doctorName;
    private Integer titleLevel;
    private LocalDateTime visitTime;
    private Integer status;
    private Integer appointmentType;
}

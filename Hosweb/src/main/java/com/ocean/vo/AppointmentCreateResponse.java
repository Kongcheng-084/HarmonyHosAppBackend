package com.ocean.vo;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class AppointmentCreateResponse {
    private String appointmentNo;
    private String visitTime;
}

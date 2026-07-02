package com.ocean.vo;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class PatientListResponse {
    private Integer patientId;
    private String name;
    private Integer gender;
    private String idCard;
    private String phone;
    private Integer relationship;
}

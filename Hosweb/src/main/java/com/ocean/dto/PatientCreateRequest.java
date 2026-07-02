package com.ocean.dto;

import lombok.Data;

@Data
public class PatientCreateRequest {
    private String name;
    private Integer gender;
    private String idCard;
    private String phone;
    private Integer relationship;
}

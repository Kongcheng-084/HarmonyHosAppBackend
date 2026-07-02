package com.ocean.vo;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class DeptDoctorResponse {
    private Integer doctorId;
    private String name;
    private Integer titleLevel;
    private String deptName;
}

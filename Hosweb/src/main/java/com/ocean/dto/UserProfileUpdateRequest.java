package com.ocean.dto;

import lombok.Data;

@Data
public class UserProfileUpdateRequest {
    private String name;
    private Integer gender;
    private String idCard;
    private String phone;
    private String address;
}

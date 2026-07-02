package com.ocean.dto;

import lombok.Data;

@Data
public class UserRegisterRequest {
    private String name;
    private Integer gender;
    private String idCard;
    private String phone;
    private String email;
    private String password;
    private String confirmPassword;
    private String avatar;
    private String nativePlace;
    private String city;
    private String address;
}

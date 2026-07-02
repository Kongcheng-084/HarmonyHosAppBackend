package com.ocean.dto;

import lombok.Data;

@Data
public class UserAuthRequest {
    private String phone;
    private String password;
}

package com.ocean.vo;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class UserInfoResponse {
    private String name;
    private String gender;
    private String idCard;
    private String phone;
    private String address;
}

package com.ocean.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * 响应JSON数据结构
 */
@Data
public class ResponseData implements Serializable {
    private int code = 200;
    private String message = "success";
    private Object data;

    public ResponseData() {
        super();
    }

    public ResponseData(Object data) {
        super();
        this.data = data;
    }

    public ResponseData(int code, String message) {
        super();
        this.code = code;
        this.message = message;
    }

    public static ResponseData success() {
        return new ResponseData();
    }

    public static ResponseData success(Object data) {
        return new ResponseData(data);
    }

    public static ResponseData fail(int code, String message) {
        if (200 == code) {
            throw new IllegalArgumentException("错误业务状态码不可以为200");
        }
        return new ResponseData(code, message);
    }

    public static ResponseData createFail(String message) {
        return new ResponseData(100901, message);
    }

    public static ResponseData modifyFail(String message) {
        return new ResponseData(100902, message);
    }

    public static ResponseData deleteFail(String message) {
        return new ResponseData(100903, message);
    }

    public static ResponseData missParam(String message) {
        return ResponseData.fail(100400, "缺少请求参数【" + message + "】");
    }
}

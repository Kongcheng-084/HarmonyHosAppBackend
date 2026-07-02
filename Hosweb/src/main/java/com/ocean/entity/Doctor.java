package com.ocean.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;
import org.apache.ibatis.type.Alias;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@ToString
@Alias("doctor")
@TableName("doctor")
public class Doctor {

    @TableId(type = IdType.AUTO)
    private Integer doctorId;
    private String name;
    @TableField("work_no")
    private String workNo;
    private Integer gender;
    @TableField("dept_id")
    private Integer deptId;
    @TableField("id_card")
    private String idCard;
    private String phone;
    private String email;
    @TableField("native_place")
    private String nativePlace;
    @TableField("political_status")
    private String politicalStatus;
    private String education;
    @TableField("title_level")
    private Integer titleLevel;
    private String resume;
    @TableField("hire_date")
    private LocalDateTime hireDate;
    private String address;
}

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
@Alias("appointment")
@TableName("appointment")
public class Appointment {

    @TableId(type = IdType.AUTO)
    private Integer appointmentId;
    @TableField("create_time")
    private LocalDateTime createTime;
    @TableField("user_id")
    private Integer userId;
    @TableField("patient_id")
    private Integer patientId;
    @TableField("dept_id")
    private Integer deptId;
    @TableField("appointment_type")
    private Integer appointmentType;
    @TableField("doctor_id")
    private Integer doctorId;
    @TableField("visit_time")
    private LocalDateTime visitTime;
    private Integer status;
    @TableField("schedule_id")
    private Integer scheduleId;
    @TableField("appointment_no")
    private String appointmentNo;
}

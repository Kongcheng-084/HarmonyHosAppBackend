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
@Alias("schedule_instance")
@TableName("schedule_instance")
public class ScheduleInstance {

    @TableId(type = IdType.AUTO)
    private Integer instanceId;
    @TableField("dept_id")
    private Integer deptId;
    @TableField("doctor_id")
    private Integer doctorId;
    @TableField("time_period")
    private String timePeriod;
    private String ampm;
    @TableField("schedule_date")
    private LocalDateTime scheduleDate;
    @TableField("total_count")
    private Integer totalCount;
    @TableField("remain_count")
    private Integer remainCount;
    private Integer deleted;
}

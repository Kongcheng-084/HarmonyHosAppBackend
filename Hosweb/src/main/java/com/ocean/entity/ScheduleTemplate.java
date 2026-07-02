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

@Data
@NoArgsConstructor
@AllArgsConstructor
@ToString
@Alias("schedule_template")
@TableName("schedule_template")
public class ScheduleTemplate {

    @TableId(type = IdType.AUTO)
    private Integer templateId;
    @TableField("dept_id")
    private Integer deptId;
    @TableField("doctor_id")
    private Integer doctorId;
    @TableField("time_period")
    private String timePeriod;
    private String ampm;
    @TableField("day_of_week")
    private Integer dayOfWeek;
}

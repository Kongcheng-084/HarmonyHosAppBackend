package com.ocean.vo;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class ScheduleSlotResponse {
    private Integer scheduleId;
    private String time;
    private String ampm;
    private Integer remain;
}

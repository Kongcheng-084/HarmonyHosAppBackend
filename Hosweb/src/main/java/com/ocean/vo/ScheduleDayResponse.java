package com.ocean.vo;

import lombok.AllArgsConstructor;
import lombok.Data;

import java.util.List;

@Data
@AllArgsConstructor
public class ScheduleDayResponse {
    private String date;
    private List<ScheduleSlotResponse> slots;
}

package com.ocean.controller;

import com.ocean.entity.ScheduleInstance;
import com.ocean.service.IScheduleInstanceService;
import com.ocean.vo.ResponseData;
import com.ocean.vo.ScheduleDayResponse;
import com.ocean.vo.ScheduleSlotResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping({"his/schedule/instance", "api/schedule"})
public class ScheduleInstanceController {
    @Autowired
    private IScheduleInstanceService scheduleInstanceService;

    @GetMapping(params = "doctorId")
    public ResponseData queryDoctorSchedule(@RequestParam Integer doctorId) {
        LocalDate today = LocalDate.now();
        LocalDateTime start = today.atStartOfDay();
        LocalDateTime end = today.plusDays(7).atStartOfDay();

        List<ScheduleInstance> schedules = scheduleInstanceService.lambdaQuery()
                .eq(ScheduleInstance::getDoctorId, doctorId)
                .eq(ScheduleInstance::getDeleted, 0)
                .ge(ScheduleInstance::getScheduleDate, start)
                .le(ScheduleInstance::getScheduleDate, end)
                .orderByAsc(ScheduleInstance::getScheduleDate)
                .orderByAsc(ScheduleInstance::getAmpm)
                .orderByAsc(ScheduleInstance::getTimePeriod)
                .list();

        Map<LocalDate, List<ScheduleInstance>> grouped = schedules.stream()
                .collect(Collectors.groupingBy(
                        schedule -> schedule.getScheduleDate().toLocalDate(),
                        LinkedHashMap::new,
                        Collectors.toList()
                ));

        List<ScheduleDayResponse> result = new ArrayList<>();
        for (Map.Entry<LocalDate, List<ScheduleInstance>> entry : grouped.entrySet()) {
            List<ScheduleSlotResponse> slots = entry.getValue().stream()
                    .map(schedule -> new ScheduleSlotResponse(
                            schedule.getInstanceId(),
                            schedule.getTimePeriod(),
                            schedule.getAmpm(),
                            schedule.getRemainCount()
                    ))
                    .collect(Collectors.toList());
            result.add(new ScheduleDayResponse(entry.getKey().toString(), slots));
        }

        return ResponseData.success(result);
    }

    @GetMapping("list")
    public ResponseData queryList() {
        List<ScheduleInstance> list = scheduleInstanceService.list();
        return ResponseData.success(list);
    }

    @GetMapping("{id:\\d+}")
    public ResponseData getById(@PathVariable Integer id) {
        ScheduleInstance instance = scheduleInstanceService.getById(id);
        return instance != null ? ResponseData.success(instance) : ResponseData.createFail("排班不存在");
    }

    @PostMapping
    public ResponseData add(@RequestBody ScheduleInstance scheduleInstance) {
        boolean result = scheduleInstanceService.save(scheduleInstance);
        return result ? ResponseData.success() : ResponseData.createFail("添加失败");
    }

    @PutMapping
    public ResponseData update(@RequestBody ScheduleInstance scheduleInstance) {
        boolean result = scheduleInstanceService.updateById(scheduleInstance);
        return result ? ResponseData.success() : ResponseData.modifyFail("修改失败");
    }

    @DeleteMapping("{id:\\d+}")
    public ResponseData delete(@PathVariable Integer id) {
        boolean result = scheduleInstanceService.removeById(id);
        return result ? ResponseData.success() : ResponseData.deleteFail("删除失败");
    }
}

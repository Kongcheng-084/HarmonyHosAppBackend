package com.ocean.runner;

import com.ocean.entity.ScheduleInstance;
import com.ocean.entity.ScheduleTemplate;
import com.ocean.service.IScheduleInstanceService;
import com.ocean.service.IScheduleTemplateService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.stereotype.Component;

import java.time.LocalDate;
import java.util.List;

@Component
public class ScheduleInstanceInitRunner implements ApplicationRunner {
    private static final int DAYS_TO_GENERATE = 7;
    private static final int DEFAULT_TOTAL_COUNT = 30;

    @Autowired
    private IScheduleTemplateService scheduleTemplateService;

    @Autowired
    private IScheduleInstanceService scheduleInstanceService;

    @Override
    public void run(ApplicationArguments args) {
        LocalDate today = LocalDate.now();
        for (int i = 0; i <= DAYS_TO_GENERATE; i++) {
            LocalDate scheduleDate = today.plusDays(i);
            generateByDate(scheduleDate);
        }
    }

    private void generateByDate(LocalDate scheduleDate) {
        int dayOfWeek = scheduleDate.getDayOfWeek().getValue();
        List<ScheduleTemplate> templates = scheduleTemplateService.lambdaQuery()
                .eq(ScheduleTemplate::getDayOfWeek, dayOfWeek)
                .list();

        for (ScheduleTemplate template : templates) {
            boolean exists = scheduleInstanceService.lambdaQuery()
                    .eq(ScheduleInstance::getDeptId, template.getDeptId())
                    .eq(ScheduleInstance::getDoctorId, template.getDoctorId())
                    .eq(ScheduleInstance::getTimePeriod, template.getTimePeriod())
                    .eq(ScheduleInstance::getScheduleDate, scheduleDate.atStartOfDay())
                    .exists();
            if (exists) {
                continue;
            }

            ScheduleInstance instance = new ScheduleInstance();
            instance.setDeptId(template.getDeptId());
            instance.setDoctorId(template.getDoctorId());
            instance.setTimePeriod(template.getTimePeriod());
            instance.setAmpm(template.getAmpm());
            instance.setScheduleDate(scheduleDate.atStartOfDay());
            instance.setTotalCount(DEFAULT_TOTAL_COUNT);
            instance.setRemainCount(DEFAULT_TOTAL_COUNT);
            instance.setDeleted(0);
            scheduleInstanceService.save(instance);
        }
    }
}

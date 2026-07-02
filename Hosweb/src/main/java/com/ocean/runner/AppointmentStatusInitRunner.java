package com.ocean.runner;

import com.ocean.entity.Appointment;
import com.ocean.service.IAppointmentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;

@Component
public class AppointmentStatusInitRunner implements ApplicationRunner {
    @Autowired
    private IAppointmentService appointmentService;

    @Override
    public void run(ApplicationArguments args) {
        appointmentService.lambdaUpdate()
                .eq(Appointment::getStatus, 1)
                .lt(Appointment::getVisitTime, LocalDateTime.now())
                .set(Appointment::getStatus, 4)
                .update();
    }
}

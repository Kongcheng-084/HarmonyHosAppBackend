package com.ocean.runner;

import com.ocean.entity.Patient;
import com.ocean.service.IPatientService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Component
public class PatientIdCardDeduplicateRunner implements ApplicationRunner {
    @Autowired
    private IPatientService patientService;

    @Override
    public void run(ApplicationArguments args) {
        List<Patient> patients = patientService.list().stream()
                .filter(patient -> StringUtils.hasText(patient.getIdCard()))
                .sorted(Comparator.comparing(Patient::getPatientId))
                .collect(Collectors.toList());

        Map<String, List<Patient>> patientsByIdCard = new LinkedHashMap<>();
        for (Patient patient : patients) {
            patientsByIdCard.computeIfAbsent(patient.getIdCard(), key -> new ArrayList<>()).add(patient);
        }

        List<Integer> duplicatePatientIds = new ArrayList<>();
        for (List<Patient> sameIdCardPatients : patientsByIdCard.values()) {
            if (sameIdCardPatients.size() <= 1) {
                continue;
            }
            for (int i = 1; i < sameIdCardPatients.size(); i++) {
                duplicatePatientIds.add(sameIdCardPatients.get(i).getPatientId());
            }
        }

        if (!duplicatePatientIds.isEmpty()) {
            patientService.removeBatchByIds(duplicatePatientIds);
        }
    }
}

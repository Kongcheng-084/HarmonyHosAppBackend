package com.ocean.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.ocean.entity.Department;
import com.ocean.entity.DeptCategory;
import com.ocean.entity.Doctor;
import com.ocean.service.IDepartmentService;
import com.ocean.service.IDeptCategoryService;
import com.ocean.service.IDoctorService;
import com.ocean.vo.DeptDoctorResponse;
import com.ocean.vo.ResponseData;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("api/dept")
public class DeptCategoryController {
    @Autowired
    private IDeptCategoryService deptCategoryService;

    @Autowired
    private IDepartmentService departmentService;

    @Autowired
    private IDoctorService doctorService;

    @GetMapping("category")
    public ResponseData queryCategory() {
        QueryWrapper<DeptCategory> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("is_delete", 0);
        queryWrapper.orderByAsc("sort_order");
        List<DeptCategory> categoryList = deptCategoryService.list(queryWrapper);
        return ResponseData.success(categoryList);
    }

    @GetMapping("doctors")
    public ResponseData queryDoctors(@RequestParam Integer deptId) {
        Department department = departmentService.getById(deptId);
        if (department == null) {
            return ResponseData.createFail("科室不存在");
        }

        List<Doctor> doctors = doctorService.lambdaQuery()
                .eq(Doctor::getDeptId, deptId)
                .list();
        List<DeptDoctorResponse> result = doctors.stream()
                .map(doctor -> new DeptDoctorResponse(
                        doctor.getDoctorId(),
                        doctor.getName(),
                        doctor.getTitleLevel(),
                        department.getDeptName()
                ))
                .collect(Collectors.toList());
        return ResponseData.success(result);
    }
}

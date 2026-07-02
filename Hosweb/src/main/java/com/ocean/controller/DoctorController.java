package com.ocean.controller;

import com.ocean.entity.Doctor;
import com.ocean.service.IDoctorService;
import com.ocean.vo.ResponseData;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("his/doctor")
public class DoctorController {

    @Autowired
    private IDoctorService doctorService;

    @GetMapping("list")
    public ResponseData queryList() {
        List<Doctor> list = doctorService.list();
        return ResponseData.success(list);
    }

    @GetMapping("{id}")
    public ResponseData getById(@PathVariable Integer id) {
        Doctor doctor = doctorService.getById(id);
        return doctor != null ? ResponseData.success(doctor) : ResponseData.createFail("医生不存在");
    }

    @PostMapping
    public ResponseData add(@RequestBody Doctor doctor) {
        boolean result = doctorService.save(doctor);
        return result ? ResponseData.success() : ResponseData.createFail("添加失败");
    }

    @PutMapping
    public ResponseData update(@RequestBody Doctor doctor) {
        boolean result = doctorService.updateById(doctor);
        return result ? ResponseData.success() : ResponseData.modifyFail("修改失败");
    }

    @DeleteMapping("{id}")
    public ResponseData delete(@PathVariable Integer id) {
        boolean result = doctorService.removeById(id);
        return result ? ResponseData.success() : ResponseData.deleteFail("删除失败");
    }
}

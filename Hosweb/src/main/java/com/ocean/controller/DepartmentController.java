package com.ocean.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.ocean.entity.Department;
import com.ocean.service.IDepartmentService;
import com.ocean.vo.ResponseData;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("his/department")
public class DepartmentController {

    @Autowired
    private IDepartmentService departmentService;

    @GetMapping("list")
    public ResponseData queryList() {
        QueryWrapper<Department> qw = new QueryWrapper<>();
        qw.eq("deleted", 0);
        qw.orderByAsc("sort_index");
        List<Department> list = departmentService.list(qw);
        return ResponseData.success(list);
    }

    @GetMapping("{id}")
    public ResponseData getById(@PathVariable Integer id) {
        Department dept = departmentService.getById(id);
        return dept != null ? ResponseData.success(dept) : ResponseData.createFail("科室不存在");
    }

    @PostMapping
    public ResponseData add(@RequestBody Department department) {
        boolean result = departmentService.save(department);
        return result ? ResponseData.success() : ResponseData.createFail("添加失败");
    }

    @PutMapping
    public ResponseData update(@RequestBody Department department) {
        boolean result = departmentService.updateById(department);
        return result ? ResponseData.success() : ResponseData.modifyFail("修改失败");
    }

    @DeleteMapping("{id}")
    public ResponseData delete(@PathVariable Integer id) {
        boolean result = departmentService.removeById(id);
        return result ? ResponseData.success() : ResponseData.deleteFail("删除失败");
    }
}

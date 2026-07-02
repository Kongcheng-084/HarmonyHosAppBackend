package com.ocean.controller;

import com.ocean.entity.ScheduleTemplate;
import com.ocean.service.IScheduleTemplateService;
import com.ocean.vo.ResponseData;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("his/schedule/template")
public class ScheduleTemplateController {

    @Autowired
    private IScheduleTemplateService scheduleTemplateService;

    @GetMapping("list")
    public ResponseData queryList() {
        List<ScheduleTemplate> list = scheduleTemplateService.list();
        return ResponseData.success(list);
    }

    @GetMapping("{id}")
    public ResponseData getById(@PathVariable Integer id) {
        ScheduleTemplate template = scheduleTemplateService.getById(id);
        return template != null ? ResponseData.success(template) : ResponseData.createFail("排班模板不存在");
    }

    @PostMapping
    public ResponseData add(@RequestBody ScheduleTemplate scheduleTemplate) {
        boolean result = scheduleTemplateService.save(scheduleTemplate);
        return result ? ResponseData.success() : ResponseData.createFail("添加失败");
    }

    @PutMapping
    public ResponseData update(@RequestBody ScheduleTemplate scheduleTemplate) {
        boolean result = scheduleTemplateService.updateById(scheduleTemplate);
        return result ? ResponseData.success() : ResponseData.modifyFail("修改失败");
    }

    @DeleteMapping("{id}")
    public ResponseData delete(@PathVariable Integer id) {
        boolean result = scheduleTemplateService.removeById(id);
        return result ? ResponseData.success() : ResponseData.deleteFail("删除失败");
    }
}

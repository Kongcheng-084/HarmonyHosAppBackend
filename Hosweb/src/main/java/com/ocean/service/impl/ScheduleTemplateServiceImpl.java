package com.ocean.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ocean.entity.ScheduleTemplate;
import com.ocean.mapper.ScheduleTemplateMapper;
import com.ocean.service.IScheduleTemplateService;
import org.springframework.stereotype.Service;

@Service
public class ScheduleTemplateServiceImpl extends ServiceImpl<ScheduleTemplateMapper, ScheduleTemplate> implements IScheduleTemplateService {
}

package com.ocean.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ocean.entity.ScheduleInstance;
import com.ocean.mapper.ScheduleInstanceMapper;
import com.ocean.service.IScheduleInstanceService;
import org.springframework.stereotype.Service;

@Service
public class ScheduleInstanceServiceImpl extends ServiceImpl<ScheduleInstanceMapper, ScheduleInstance> implements IScheduleInstanceService {
}

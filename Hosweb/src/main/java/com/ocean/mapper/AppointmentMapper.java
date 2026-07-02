package com.ocean.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ocean.entity.Appointment;
import com.ocean.vo.AppointmentRecordResponse;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface AppointmentMapper extends BaseMapper<Appointment> {
    List<AppointmentRecordResponse> selectAppointmentRecords(@Param("userId") Integer userId,
                                                             @Param("historyOnly") Boolean historyOnly);
}

package com.ocean.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;
import org.apache.ibatis.type.Alias;

@Data
@NoArgsConstructor
@AllArgsConstructor
@ToString
@Alias("patient")
@TableName("patient")
public class Patient {

    @TableId(type = IdType.AUTO)
    private Integer patientId;
    private String name;
    private Integer gender;
    @TableField("id_card")
    private String idCard;
    private String phone;
    @TableField("user_id")
    private Integer userId;
    @TableField("user_relation")
    private Integer relationship;
}

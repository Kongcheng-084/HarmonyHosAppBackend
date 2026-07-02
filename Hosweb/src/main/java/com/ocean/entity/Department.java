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

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@ToString
@Alias("department")
@TableName("department")
public class Department {

    @TableId(type = IdType.AUTO)
    private Integer deptId;
    @TableField("dept_name")
    private String deptName;
    @TableField("dept_code")
    private String deptCode;
    @TableField("category_id")
    private Integer categoryId;
    @TableField("sort_index")
    private Integer sortIndex;
    private Integer deleted;
}

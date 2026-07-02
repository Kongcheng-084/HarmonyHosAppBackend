package com.ocean.entity;


//科室分类实体类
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
@Alias("dept_category")
@TableName("dept_category")
public class DeptCategory {

    @TableId(type = IdType.AUTO)
    private Integer categoryId;
    @TableField("category_name")
    //科室分类名称
    private String name;

    //排序
    private Integer sortOrder;


    //逻辑删除
    private Integer isDelete;

}

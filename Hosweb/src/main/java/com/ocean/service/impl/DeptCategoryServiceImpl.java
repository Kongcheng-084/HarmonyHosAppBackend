package com.ocean.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ocean.entity.DeptCategory;
import com.ocean.mapper.DeptCategoryMapper;
import com.ocean.service.IDeptCategoryService;
import org.springframework.stereotype.Service;

@Service
public class DeptCategoryServiceImpl extends ServiceImpl<DeptCategoryMapper, DeptCategory> implements IDeptCategoryService {
}

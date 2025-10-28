package com.cl.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.cl.utils.PageUtils;
import com.cl.utils.Query;


import com.cl.dao.GonglveleixingDao;
import com.cl.entity.GonglveleixingEntity;
import com.cl.service.GonglveleixingService;
import com.cl.entity.view.GonglveleixingView;

@Service("gonglveleixingService")
public class GonglveleixingServiceImpl extends ServiceImpl<GonglveleixingDao, GonglveleixingEntity> implements GonglveleixingService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<GonglveleixingEntity> page = this.selectPage(
                new Query<GonglveleixingEntity>(params).getPage(),
                new EntityWrapper<GonglveleixingEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<GonglveleixingEntity> wrapper) {
		  Page<GonglveleixingView> page =new Query<GonglveleixingView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<GonglveleixingView> selectListView(Wrapper<GonglveleixingEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public GonglveleixingView selectView(Wrapper<GonglveleixingEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}

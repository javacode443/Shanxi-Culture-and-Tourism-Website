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


import com.cl.dao.YunyingshangDao;
import com.cl.entity.YunyingshangEntity;
import com.cl.service.YunyingshangService;
import com.cl.entity.view.YunyingshangView;

@Service("yunyingshangService")
public class YunyingshangServiceImpl extends ServiceImpl<YunyingshangDao, YunyingshangEntity> implements YunyingshangService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<YunyingshangEntity> page = this.selectPage(
                new Query<YunyingshangEntity>(params).getPage(),
                new EntityWrapper<YunyingshangEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<YunyingshangEntity> wrapper) {
		  Page<YunyingshangView> page =new Query<YunyingshangView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<YunyingshangView> selectListView(Wrapper<YunyingshangEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public YunyingshangView selectView(Wrapper<YunyingshangEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}

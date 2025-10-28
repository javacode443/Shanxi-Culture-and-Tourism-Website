package com.cl.dao;

import com.cl.entity.GonglveleixingEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.GonglveleixingView;


/**
 * 攻略类型
 * 
 * @author 
 * @email 
 * @date 2024-02-05 21:53:23
 */
public interface GonglveleixingDao extends BaseMapper<GonglveleixingEntity> {
	
	List<GonglveleixingView> selectListView(@Param("ew") Wrapper<GonglveleixingEntity> wrapper);

	List<GonglveleixingView> selectListView(Pagination page,@Param("ew") Wrapper<GonglveleixingEntity> wrapper);
	
	GonglveleixingView selectView(@Param("ew") Wrapper<GonglveleixingEntity> wrapper);
	

}

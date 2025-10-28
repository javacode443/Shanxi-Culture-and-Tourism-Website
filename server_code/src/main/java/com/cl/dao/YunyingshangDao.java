package com.cl.dao;

import com.cl.entity.YunyingshangEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.YunyingshangView;


/**
 * 运营商
 * 
 * @author 
 * @email 
 * @date 2024-02-05 21:53:23
 */
public interface YunyingshangDao extends BaseMapper<YunyingshangEntity> {
	
	List<YunyingshangView> selectListView(@Param("ew") Wrapper<YunyingshangEntity> wrapper);

	List<YunyingshangView> selectListView(Pagination page,@Param("ew") Wrapper<YunyingshangEntity> wrapper);
	
	YunyingshangView selectView(@Param("ew") Wrapper<YunyingshangEntity> wrapper);
	

}

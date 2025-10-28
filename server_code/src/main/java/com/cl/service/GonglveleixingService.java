package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.GonglveleixingEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.GonglveleixingView;


/**
 * 攻略类型
 *
 * @author 
 * @email 
 * @date 2024-02-05 21:53:23
 */
public interface GonglveleixingService extends IService<GonglveleixingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<GonglveleixingView> selectListView(Wrapper<GonglveleixingEntity> wrapper);
   	
   	GonglveleixingView selectView(@Param("ew") Wrapper<GonglveleixingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<GonglveleixingEntity> wrapper);
   	

}


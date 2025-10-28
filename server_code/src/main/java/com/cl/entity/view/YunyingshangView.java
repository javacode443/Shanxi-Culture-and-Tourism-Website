package com.cl.entity.view;

import com.cl.entity.YunyingshangEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.cl.utils.EncryptUtil;
 

/**
 * 运营商
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2024-02-05 21:53:23
 */
@TableName("yunyingshang")
public class YunyingshangView  extends YunyingshangEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public YunyingshangView(){
	}
 
 	public YunyingshangView(YunyingshangEntity yunyingshangEntity){
 	try {
			BeanUtils.copyProperties(this, yunyingshangEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}

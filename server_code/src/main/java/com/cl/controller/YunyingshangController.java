package com.cl.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Map;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletRequest;

import com.cl.utils.ValidatorUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.cl.annotation.IgnoreAuth;

import com.cl.entity.YunyingshangEntity;
import com.cl.entity.view.YunyingshangView;

import com.cl.service.YunyingshangService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 运营商
 * 后端接口
 * @author 
 * @email 
 * @date 2024-02-05 21:53:23
 */
@RestController
@RequestMapping("/yunyingshang")
public class YunyingshangController {
    @Autowired
    private YunyingshangService yunyingshangService;



    
	@Autowired
	private TokenService tokenService;
	
	/**
	 * 登录
	 */
	@IgnoreAuth
	@RequestMapping(value = "/login")
	public R login(String username, String password, String captcha, HttpServletRequest request) {
		YunyingshangEntity u = yunyingshangService.selectOne(new EntityWrapper<YunyingshangEntity>().eq("yunyingshangzhanghao", username));
        if(u==null || !u.getMima().equals(password)) {
            return R.error("账号或密码不正确");
        }
        if(!"是".equals(u.getSfsh())) return R.error("账号已锁定，请联系管理员审核。");
		String token = tokenService.generateToken(u.getId(), username,"yunyingshang",  "运营商" );
		return R.ok().put("token", token);
	}


	
	/**
     * 注册
     */
	@IgnoreAuth
    @RequestMapping("/register")
    public R register(@RequestBody YunyingshangEntity yunyingshang){
    	//ValidatorUtils.validateEntity(yunyingshang);
    	YunyingshangEntity u = yunyingshangService.selectOne(new EntityWrapper<YunyingshangEntity>().eq("yunyingshangzhanghao", yunyingshang.getYunyingshangzhanghao()));
		if(u!=null) {
			return R.error("注册用户已存在");
		}
		Long uId = new Date().getTime();
		yunyingshang.setId(uId);
        yunyingshangService.insert(yunyingshang);
        return R.ok();
    }

	
	/**
	 * 退出
	 */
	@RequestMapping("/logout")
	public R logout(HttpServletRequest request) {
		request.getSession().invalidate();
		return R.ok("退出成功");
	}
	
	/**
     * 获取用户的session用户信息
     */
    @RequestMapping("/session")
    public R getCurrUser(HttpServletRequest request){
    	Long id = (Long)request.getSession().getAttribute("userId");
        YunyingshangEntity u = yunyingshangService.selectById(id);
        return R.ok().put("data", u);
    }
    
    /**
     * 密码重置
     */
    @IgnoreAuth
	@RequestMapping(value = "/resetPass")
    public R resetPass(String username, HttpServletRequest request){
    	YunyingshangEntity u = yunyingshangService.selectOne(new EntityWrapper<YunyingshangEntity>().eq("yunyingshangzhanghao", username));
    	if(u==null) {
    		return R.error("账号不存在");
    	}
        u.setMima("123456");
        yunyingshangService.updateById(u);
        return R.ok("密码已重置为：123456");
    }


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,YunyingshangEntity yunyingshang,
		HttpServletRequest request){
        EntityWrapper<YunyingshangEntity> ew = new EntityWrapper<YunyingshangEntity>();

		PageUtils page = yunyingshangService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yunyingshang), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,YunyingshangEntity yunyingshang, 
		HttpServletRequest request){
        EntityWrapper<YunyingshangEntity> ew = new EntityWrapper<YunyingshangEntity>();

		PageUtils page = yunyingshangService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yunyingshang), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( YunyingshangEntity yunyingshang){
       	EntityWrapper<YunyingshangEntity> ew = new EntityWrapper<YunyingshangEntity>();
      	ew.allEq(MPUtil.allEQMapPre( yunyingshang, "yunyingshang")); 
        return R.ok().put("data", yunyingshangService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(YunyingshangEntity yunyingshang){
        EntityWrapper< YunyingshangEntity> ew = new EntityWrapper< YunyingshangEntity>();
 		ew.allEq(MPUtil.allEQMapPre( yunyingshang, "yunyingshang")); 
		YunyingshangView yunyingshangView =  yunyingshangService.selectView(ew);
		return R.ok("查询运营商成功").put("data", yunyingshangView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        YunyingshangEntity yunyingshang = yunyingshangService.selectById(id);
		yunyingshang = yunyingshangService.selectView(new EntityWrapper<YunyingshangEntity>().eq("id", id));
        return R.ok().put("data", yunyingshang);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        YunyingshangEntity yunyingshang = yunyingshangService.selectById(id);
		yunyingshang = yunyingshangService.selectView(new EntityWrapper<YunyingshangEntity>().eq("id", id));
        return R.ok().put("data", yunyingshang);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody YunyingshangEntity yunyingshang, HttpServletRequest request){
    	yunyingshang.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(yunyingshang);
    	YunyingshangEntity u = yunyingshangService.selectOne(new EntityWrapper<YunyingshangEntity>().eq("yunyingshangzhanghao", yunyingshang.getYunyingshangzhanghao()));
		if(u!=null) {
			return R.error("用户已存在");
		}
		yunyingshang.setId(new Date().getTime());
        yunyingshangService.insert(yunyingshang);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody YunyingshangEntity yunyingshang, HttpServletRequest request){
    	yunyingshang.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(yunyingshang);
    	YunyingshangEntity u = yunyingshangService.selectOne(new EntityWrapper<YunyingshangEntity>().eq("yunyingshangzhanghao", yunyingshang.getYunyingshangzhanghao()));
		if(u!=null) {
			return R.error("用户已存在");
		}
		yunyingshang.setId(new Date().getTime());
        yunyingshangService.insert(yunyingshang);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody YunyingshangEntity yunyingshang, HttpServletRequest request){
        //ValidatorUtils.validateEntity(yunyingshang);
        yunyingshangService.updateById(yunyingshang);//全部更新
        return R.ok();
    }

    /**
     * 审核
     */
    @RequestMapping("/shBatch")
    @Transactional
    public R update(@RequestBody Long[] ids, @RequestParam String sfsh, @RequestParam String shhf){
        List<YunyingshangEntity> list = new ArrayList<YunyingshangEntity>();
        for(Long id : ids) {
            YunyingshangEntity yunyingshang = yunyingshangService.selectById(id);
            yunyingshang.setSfsh(sfsh);
            yunyingshang.setShhf(shhf);
            list.add(yunyingshang);
        }
        yunyingshangService.updateBatchById(list);
        return R.ok();
    }


    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        yunyingshangService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}

package com.cl.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotEmpty;
import javax.validation.constraints.NotNull;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.beanutils.BeanUtils;
import com.baomidou.mybatisplus.annotations.TableField;
import com.baomidou.mybatisplus.enums.FieldFill;
import com.baomidou.mybatisplus.enums.IdType;


/**
 * 旅游攻略
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-02-05 21:53:22
 */
@TableName("lvyougonglve")
public class LvyougonglveEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public LvyougonglveEntity() {
		
	}
	
	public LvyougonglveEntity(T t) {
		try {
			BeanUtils.copyProperties(this, t);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	/**
	 * 主键id
	 */
	@TableId
	private Long id;
	/**
	 * 攻略名称
	 */
					
	private String gonglvemingcheng;
	
	/**
	 * 攻略类型
	 */
					
	private String gonglveleixing;
	
	/**
	 * 图片
	 */
					
	private String tupian;
	
	/**
	 * 起点
	 */
					
	private String qidian;
	
	/**
	 * 途径路段
	 */
					
	private String tujingluduan;
	
	/**
	 * 目的地
	 */
					
	private String mudedi;
	
	/**
	 * 出行方式
	 */
					
	private String chuxingfangshi;
	
	/**
	 * 美食推荐
	 */
					
	private String meishituijian;
	
	/**
	 * 景点推荐
	 */
					
	private String jingdiantuijian;
	
	/**
	 * 酒店推荐
	 */
					
	private String jiudiantuijian;
	
	/**
	 * 攻略详情
	 */
					
	private String gonglvexiangqing;
	
	/**
	 * 游玩天数
	 */
					
	private String youwantianshu;
	
	/**
	 * 预计费用
	 */
					
	private String yujifeiyong;
	
	/**
	 * 用户账号
	 */
					
	private String yonghuzhanghao;
	
	/**
	 * 收藏数量
	 */
					
	private Integer storeupnum;
	
	/**
	 * 是否审核
	 */
					
	private String sfsh;
	
	/**
	 * 回复内容
	 */
					
	private String shhf;
	
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：攻略名称
	 */
	public void setGonglvemingcheng(String gonglvemingcheng) {
		this.gonglvemingcheng = gonglvemingcheng;
	}
	/**
	 * 获取：攻略名称
	 */
	public String getGonglvemingcheng() {
		return gonglvemingcheng;
	}
	/**
	 * 设置：攻略类型
	 */
	public void setGonglveleixing(String gonglveleixing) {
		this.gonglveleixing = gonglveleixing;
	}
	/**
	 * 获取：攻略类型
	 */
	public String getGonglveleixing() {
		return gonglveleixing;
	}
	/**
	 * 设置：图片
	 */
	public void setTupian(String tupian) {
		this.tupian = tupian;
	}
	/**
	 * 获取：图片
	 */
	public String getTupian() {
		return tupian;
	}
	/**
	 * 设置：起点
	 */
	public void setQidian(String qidian) {
		this.qidian = qidian;
	}
	/**
	 * 获取：起点
	 */
	public String getQidian() {
		return qidian;
	}
	/**
	 * 设置：途径路段
	 */
	public void setTujingluduan(String tujingluduan) {
		this.tujingluduan = tujingluduan;
	}
	/**
	 * 获取：途径路段
	 */
	public String getTujingluduan() {
		return tujingluduan;
	}
	/**
	 * 设置：目的地
	 */
	public void setMudedi(String mudedi) {
		this.mudedi = mudedi;
	}
	/**
	 * 获取：目的地
	 */
	public String getMudedi() {
		return mudedi;
	}
	/**
	 * 设置：出行方式
	 */
	public void setChuxingfangshi(String chuxingfangshi) {
		this.chuxingfangshi = chuxingfangshi;
	}
	/**
	 * 获取：出行方式
	 */
	public String getChuxingfangshi() {
		return chuxingfangshi;
	}
	/**
	 * 设置：美食推荐
	 */
	public void setMeishituijian(String meishituijian) {
		this.meishituijian = meishituijian;
	}
	/**
	 * 获取：美食推荐
	 */
	public String getMeishituijian() {
		return meishituijian;
	}
	/**
	 * 设置：景点推荐
	 */
	public void setJingdiantuijian(String jingdiantuijian) {
		this.jingdiantuijian = jingdiantuijian;
	}
	/**
	 * 获取：景点推荐
	 */
	public String getJingdiantuijian() {
		return jingdiantuijian;
	}
	/**
	 * 设置：酒店推荐
	 */
	public void setJiudiantuijian(String jiudiantuijian) {
		this.jiudiantuijian = jiudiantuijian;
	}
	/**
	 * 获取：酒店推荐
	 */
	public String getJiudiantuijian() {
		return jiudiantuijian;
	}
	/**
	 * 设置：攻略详情
	 */
	public void setGonglvexiangqing(String gonglvexiangqing) {
		this.gonglvexiangqing = gonglvexiangqing;
	}
	/**
	 * 获取：攻略详情
	 */
	public String getGonglvexiangqing() {
		return gonglvexiangqing;
	}
	/**
	 * 设置：游玩天数
	 */
	public void setYouwantianshu(String youwantianshu) {
		this.youwantianshu = youwantianshu;
	}
	/**
	 * 获取：游玩天数
	 */
	public String getYouwantianshu() {
		return youwantianshu;
	}
	/**
	 * 设置：预计费用
	 */
	public void setYujifeiyong(String yujifeiyong) {
		this.yujifeiyong = yujifeiyong;
	}
	/**
	 * 获取：预计费用
	 */
	public String getYujifeiyong() {
		return yujifeiyong;
	}
	/**
	 * 设置：用户账号
	 */
	public void setYonghuzhanghao(String yonghuzhanghao) {
		this.yonghuzhanghao = yonghuzhanghao;
	}
	/**
	 * 获取：用户账号
	 */
	public String getYonghuzhanghao() {
		return yonghuzhanghao;
	}
	/**
	 * 设置：收藏数量
	 */
	public void setStoreupnum(Integer storeupnum) {
		this.storeupnum = storeupnum;
	}
	/**
	 * 获取：收藏数量
	 */
	public Integer getStoreupnum() {
		return storeupnum;
	}
	/**
	 * 设置：是否审核
	 */
	public void setSfsh(String sfsh) {
		this.sfsh = sfsh;
	}
	/**
	 * 获取：是否审核
	 */
	public String getSfsh() {
		return sfsh;
	}
	/**
	 * 设置：回复内容
	 */
	public void setShhf(String shhf) {
		this.shhf = shhf;
	}
	/**
	 * 获取：回复内容
	 */
	public String getShhf() {
		return shhf;
	}

}

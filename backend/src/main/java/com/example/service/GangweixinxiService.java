package com.example.service;


import com.baomidou.mybatisplus.extension.service.IService;
import com.example.entity.Gangweixinxi;
import com.example.vo.GangweixinxiVo;

import javax.servlet.http.HttpServletRequest;
import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

public interface GangweixinxiService extends IService<Gangweixinxi> {
    Gangweixinxi add(Gangweixinxi gangweixinxi);
    void delete(Long id);
    void update(Gangweixinxi gangweixinxi);
    Gangweixinxi findById(Integer id);
    GangweixinxiVo findPage(GangweixinxiVo gangweixinxiVo);
	
    void deleteList(List<Gangweixinxi> list);
	
	
	List<Map<String, Object>> daochuexcel();
	
	/**
	 * 智能推荐岗位
	 */
	List<Map<String, Object>> getJobRecommendations(String gangweimingcheng, BigDecimal xinziMin, BigDecimal xinziMax, Integer limit);
	
	/**
	 * 根据岗位类别推荐
	 */
	List<Map<String, Object>> getRecommendationsByCategory(String gangweileibie, BigDecimal xinziMin, BigDecimal xinziMax, Integer limit);
	
	//youxxianxci
}

package com.example.dao;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.entity.Yonghupianhao;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;
import java.util.Map;

@Mapper
public interface YonghupianhaoDao extends BaseMapper<Yonghupianhao> {
    
    @Select("SELECT * FROM yonghupianhao WHERE yonghuming = #{yonghuming}")
    Yonghupianhao findByYonghuming(@Param("yonghuming") String yonghuming);
    
    @Select("SELECT * FROM yonghupianhao WHERE yonghuming = #{yonghuming} AND gangweileibie = #{gangweileibie}")
    Yonghupianhao findByYonghumingAndGangweileibie(@Param("yonghuming") String yonghuming, @Param("gangweileibie") String gangweileibie);
    
    @Select("SELECT * FROM yonghupianhao ORDER BY addtime DESC")
    List<Map<String, Object>> daochuexcel();
} 
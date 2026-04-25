package com.example.dao;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.entity.Gangweituijian;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

@Mapper
public interface GangweituijianDao extends BaseMapper<Gangweituijian> {
    
    @Select("SELECT * FROM gangweituijian WHERE yonghuming = #{yonghuming} AND gangwei_id = #{gangweiId}")
    Gangweituijian findByUserAndJob(@Param("yonghuming") String yonghuming, @Param("gangweiId") Integer gangweiId);
    
    @Update("UPDATE gangweituijian SET click_count = click_count + 1 WHERE id = #{id}")
    int incrementClickCount(@Param("id") Integer id);
    
    @Update("UPDATE gangweituijian SET apply_count = apply_count + 1 WHERE id = #{id}")
    int incrementApplyCount(@Param("id") Integer id);
} 
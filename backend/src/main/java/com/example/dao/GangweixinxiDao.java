package com.example.dao;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.entity.Gangweixinxi;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

@Mapper
public interface GangweixinxiDao extends BaseMapper<Gangweixinxi> {

@Select("select * from gangweixinxi")
List<Map<String, Object>> daochuexcel();

// 智能推荐岗位查询
@Select("SELECT g.*, q.qiyemingcheng, q.qiyejianjie, " +
        "(CASE " +
        "  WHEN g.gangweimingcheng LIKE CONCAT('%', #{gangweimingcheng}, '%') THEN 40 " +
        "  WHEN #{gangweimingcheng} LIKE CONCAT('%', g.gangweimingcheng, '%') THEN 35 " +
        "  ELSE 0 " +
        "END + " +
        "CASE " +
        "  WHEN CAST(REPLACE(g.xinzi, ',', '') AS DECIMAL(10,2)) BETWEEN #{xinziMin} AND #{xinziMax} THEN 30 " +
        "  WHEN CAST(REPLACE(g.xinzi, ',', '') AS DECIMAL(10,2)) >= #{xinziMin} * 0.8 THEN 25 " +
        "  WHEN CAST(REPLACE(g.xinzi, ',', '') AS DECIMAL(10,2)) <= #{xinziMax} * 1.2 THEN 20 " +
        "  ELSE 10 " +
        "END + " +
        "(DATEDIFF(NOW(), g.addtime) <= 7) * 10) AS recommend_score " +
        "FROM gangweixinxi g " +
        "LEFT JOIN qiyexinxi q ON g.qiyehao = q.qiyehao " +
        "WHERE g.xuqiurenshu > 0 " +
        "HAVING recommend_score > 0 " +
        "ORDER BY recommend_score DESC, g.addtime DESC " +
        "LIMIT #{limit}")
List<Map<String, Object>> getJobRecommendations(@Param("gangweimingcheng") String gangweimingcheng, 
                                               @Param("xinziMin") BigDecimal xinziMin, 
                                               @Param("xinziMax") BigDecimal xinziMax, 
                                               @Param("limit") Integer limit);

// 根据岗位类别推荐
@Select("SELECT g.*, q.qiyemingcheng, q.qiyejianjie, " +
        "(CASE " +
        "  WHEN g.gangweileibie = #{gangweileibie} THEN 40 " +
        "  ELSE 0 " +
        "END + " +
        "CASE " +
        "  WHEN CAST(REPLACE(g.xinzi, ',', '') AS DECIMAL(10,2)) BETWEEN #{xinziMin} AND #{xinziMax} THEN 30 " +
        "  ELSE 10 " +
        "END + " +
        "(DATEDIFF(NOW(), g.addtime) <= 7) * 10) AS recommend_score " +
        "FROM gangweixinxi g " +
        "LEFT JOIN qiyexinxi q ON g.qiyehao = q.qiyehao " +
        "WHERE g.xuqiurenshu > 0 " +
        "HAVING recommend_score > 0 " +
        "ORDER BY recommend_score DESC, g.addtime DESC " +
        "LIMIT #{limit}")
List<Map<String, Object>> getRecommendationsByCategory(@Param("gangweileibie") String gangweileibie, 
                                                      @Param("xinziMin") BigDecimal xinziMin, 
                                                      @Param("xinziMax") BigDecimal xinziMax, 
                                                      @Param("limit") Integer limit);

//youxxianxci

//tonxgji1

}

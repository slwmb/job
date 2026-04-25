package com.example.vo;

import lombok.Data;
import java.math.BigDecimal;

@Data
public class JobRecommendationVo {
    
    /**
     * 期望岗位名称
     */
    private String gangweimingcheng;
    
    /**
     * 期望最低薪资
     */
    private BigDecimal xinziMin;
    
    /**
     * 期望最高薪资
     */
    private BigDecimal xinziMax;
    
    /**
     * 期望工作地点
     */
    private String gongzuodidian;
    
    /**
     * 经验要求
     */
    private String jingyan;
    
    /**
     * 学历要求
     */
    private String xueli;
    
    /**
     * 用户名（用于保存偏好）
     */
    private String yonghuming;
    
    /**
     * 推荐数量限制
     */
    private Integer limit = 10;
} 
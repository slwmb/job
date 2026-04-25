package com.example.vo;

import lombok.Data;
import java.math.BigDecimal;
import java.util.Date;

@Data
public class JobRecommendationResultVo {
    
    /**
     * 岗位ID
     */
    private Integer id;
    
    /**
     * 岗位名称
     */
    private String gangweimingcheng;
    
    /**
     * 工作地点
     */
    private String gongzuodidian;
    
    /**
     * 工作时间
     */
    private String gongzuoshijian;
    
    /**
     * 需求人数
     */
    private String xuqiurenshu;
    
    /**
     * 薪资
     */
    private String xinzi;
    
    /**
     * 岗位描述
     */
    private String gangweimiaoshu;
    
    /**
     * 岗位图片
     */
    private String tupian;
    
    /**
     * 企业号
     */
    private String qiyehao;
    
    /**
     * 企业名称
     */
    private String qiyemingcheng;
    
    /**
     * 企业简介
     */
    private String qiyejianjie;
    
    /**
     * 负责人
     */
    private String fuzeren;
    
    /**
     * 联系电话
     */
    private String lianxidianhua;
    
    /**
     * 岗位类别
     */
    private String gangweileibie;
    
    /**
     * 经验要求
     */
    private String jingyan;
    
    /**
     * 学历要求
     */
    private String xueli;
    
    /**
     * 岗位级别
     */
    private String jibie;
    
    /**
     * 技能标签
     */
    private String tags;
    
    /**
     * 推荐分数
     */
    private BigDecimal recommendScore;
    
    /**
     * 添加时间
     */
    private Date addtime;
} 
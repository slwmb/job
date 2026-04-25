package com.example.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

@TableName("gangweituijian")
@Data
public class Gangweituijian {
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    
    @TableField(value = "yonghuming")
    private String yonghuming;
    
    @TableField(value = "gangwei_id")
    private Integer gangweiId;
    
    @TableField(value = "tuijian_score")
    private BigDecimal tuijianScore;
    
    @TableField(value = "click_count")
    private Integer clickCount;
    
    @TableField(value = "apply_count")
    private Integer applyCount;
    
    @TableField(value = "addtime")
    private Date addtime;
} 
package com.example.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

@TableName("yonghupianhao")
@Data
public class Yonghupianhao {
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    
    @TableField(value = "yonghuming")
    private String yonghuming;
    
    @TableField(value = "gangweileibie")
    private String gangweileibie;
    
    @TableField(value = "xinzi_min")
    private BigDecimal xinziMin;
    
    @TableField(value = "xinzi_max")
    private BigDecimal xinziMax;
    
    @TableField(value = "gongzuodidian")
    private String gongzuodidian;
    
    @TableField(value = "jingyan")
    private String jingyan;
    
    @TableField(value = "xueli")
    private String xueli;
    
    @TableField(value = "addtime")
    private Date addtime;
} 
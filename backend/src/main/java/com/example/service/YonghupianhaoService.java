package com.example.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.entity.Yonghupianhao;
import com.example.vo.YonghupianhaoVo;

import java.util.List;
import java.util.Map;

public interface YonghupianhaoService extends IService<Yonghupianhao> {
    
    /**
     * 根据用户名查找用户偏好
     */
    Yonghupianhao findByYonghuming(String yonghuming);
    
    /**
     * 保存或更新用户偏好
     */
    Yonghupianhao saveOrUpdatePreference(Yonghupianhao yonghupianhao);
    
    /**
     * 分页查询用户偏好
     */
    YonghupianhaoVo findPage(YonghupianhaoVo yonghupianhaoVo);
    
    /**
     * 批量删除用户偏好
     */
    void deleteList(List<Yonghupianhao> list);
    
    /**
     * 导出Excel
     */
    List<Map<String, Object>> daochuexcel();
} 
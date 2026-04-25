package com.example.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.ObjectUtils;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.dao.YonghupianhaoDao;
import com.example.entity.Yonghupianhao;
import com.example.service.YonghupianhaoService;
import com.example.vo.YonghupianhaoVo;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.stream.Collectors;

@Service("yonghupianhaoService")
public class YonghupianhaoServiceImpl extends ServiceImpl<YonghupianhaoDao, Yonghupianhao> implements YonghupianhaoService {

    @Override
    public Yonghupianhao findByYonghuming(String yonghuming) {
        return baseMapper.findByYonghuming(yonghuming);
    }

    @Override
    public Yonghupianhao saveOrUpdatePreference(Yonghupianhao yonghupianhao) {
        // 查找是否已存在用户偏好
        Yonghupianhao existing = findByYonghuming(yonghupianhao.getYonghuming());
        
        if (existing != null) {
            // 更新现有偏好
            yonghupianhao.setId(existing.getId());
            yonghupianhao.setAddtime(existing.getAddtime());
            updateById(yonghupianhao);
        } else {
            // 创建新偏好
            yonghupianhao.setAddtime(new Date());
            save(yonghupianhao);
        }
        
        return yonghupianhao;
    }

    @Override
    public YonghupianhaoVo findPage(YonghupianhaoVo yonghupianhaoVo) {
        LambdaQueryWrapper<Yonghupianhao> wrapper = Wrappers.lambdaQuery();
        
        // 添加搜索条件
        wrapper.like(ObjectUtils.isNotEmpty(yonghupianhaoVo.getYonghuming()), Yonghupianhao::getYonghuming, yonghupianhaoVo.getYonghuming());
        wrapper.like(ObjectUtils.isNotEmpty(yonghupianhaoVo.getGangweileibie()), Yonghupianhao::getGangweileibie, yonghupianhaoVo.getGangweileibie());
        
        // 按创建时间倒序排列
        wrapper.orderByDesc(Yonghupianhao::getAddtime);
        
        Page<Yonghupianhao> page = new Page<>(yonghupianhaoVo.getCurrent(), yonghupianhaoVo.getCurrentNum());
        IPage<Yonghupianhao> result = page(page, wrapper);
        
        List<Yonghupianhao> yonghupianhaos = result.getRecords();
        yonghupianhaoVo.setList(yonghupianhaos);
        yonghupianhaoVo.setPages(result.getPages());
        yonghupianhaoVo.setTotal(result.getTotal());
        yonghupianhaoVo.setCurrent(result.getCurrent());
        yonghupianhaoVo.setCurrentNum(result.getSize());
        
        return yonghupianhaoVo;
    }

    @Override
    public void deleteList(List<Yonghupianhao> list) {
        List<Integer> ids = list.stream().map(Yonghupianhao::getId).collect(Collectors.toList());
        removeByIds(ids);
    }

    @Override
    public List<Map<String, Object>> daochuexcel() {
        List<Yonghupianhao> list = list();
        return list.stream().map(item -> {
            Map<String, Object> map = new HashMap<>();
            map.put("yonghuming", item.getYonghuming());
            map.put("gangweileibie", item.getGangweileibie());
            map.put("xinziMin", item.getXinziMin());
            map.put("xinziMax", item.getXinziMax());
            map.put("gongzuodidian", item.getGongzuodidian());
            map.put("jingyan", item.getJingyan());
            map.put("xueli", item.getXueli());
            map.put("addtime", item.getAddtime());
            return map;
        }).collect(Collectors.toList());
    }
} 
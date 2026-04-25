package com.example.controller;

import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.io.IoUtil;
import cn.hutool.poi.excel.ExcelUtil;
import cn.hutool.poi.excel.ExcelWriter;
import com.example.common.Result;
import com.example.entity.Yonghupianhao;
import com.example.service.YonghupianhaoService;
import com.example.vo.YonghupianhaoVo;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.*;

@RestController
@RequestMapping(value = "/yonghupianhao")
public class YonghupianhaoController {

    @Resource
    private YonghupianhaoService yonghupianhaoService;

    /**
     * 添加用户偏好
     */
    @PostMapping
    public Result<Yonghupianhao> add(@RequestBody Yonghupianhao yonghupianhao) {
        yonghupianhaoService.saveOrUpdatePreference(yonghupianhao);
        return Result.success(yonghupianhao);
    }

    /**
     * 删除用户偏好
     */
    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Integer id) {
        yonghupianhaoService.removeById(id);
        return Result.success();
    }

    /**
     * 更新用户偏好
     */
    @PutMapping
    public Result update(@RequestBody Yonghupianhao yonghupianhao) {
        yonghupianhaoService.updateById(yonghupianhao);
        return Result.success();
    }

    /**
     * 获取用户偏好详情
     */
    @GetMapping("/{id}")
    public Result<Yonghupianhao> detail(@PathVariable Integer id) {
        Yonghupianhao yonghupianhao = yonghupianhaoService.getById(id);
        return Result.success(yonghupianhao);
    }

    /**
     * 获取所有用户偏好
     */
    @GetMapping
    public Result<List<Yonghupianhao>> all() {
        return Result.success(yonghupianhaoService.list());
    }

    /**
     * 分页查询用户偏好
     */
    @PostMapping("/page")
    public Result<YonghupianhaoVo> page(@RequestBody YonghupianhaoVo yonghupianhaoVo) {
        return Result.success(yonghupianhaoService.findPage(yonghupianhaoVo));
    }

    /**
     * 批量删除用户偏好
     */
    @PostMapping("/deleteList")
    public Result deleteList(@RequestBody YonghupianhaoVo yonghupianhaoVo) {
        yonghupianhaoService.deleteList(yonghupianhaoVo.getList());
        return Result.success();
    }

    /**
     * 导出Excel
     */
    @GetMapping("/getExcel")
    public void getExcel(HttpServletResponse response) throws IOException {
        // 1. 生成excel
        Map<String, Object> row = new LinkedHashMap<>();
        row.put("yonghuming", "用户名");
        row.put("gangweileibie", "岗位类别");
        row.put("xinziMin", "期望最低薪资");
        row.put("xinziMax", "期望最高薪资");
        row.put("gongzuodidian", "期望工作地点");
        row.put("jingyan", "经验要求");
        row.put("xueli", "学历要求");
        row.put("addtime", "创建时间");

        List<Map<String, Object>> list = CollUtil.newArrayList(row);
        List<Map<String, Object>> daochuexcellist = yonghupianhaoService.daochuexcel();
        for (Map<String, Object> map : daochuexcellist) {
            list.add(map);
        }
        
        // 2. 写excel
        ExcelWriter writer = ExcelUtil.getWriter(true);
        writer.write(list, true);
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet;charset=utf-8");
        response.setHeader("Content-Disposition", "attachment;filename=yonghupianhao.xlsx");
        ServletOutputStream out = response.getOutputStream();
        writer.flush(out, true);
        writer.close();
        IoUtil.close(System.out);
    }

    /**
     * 根据用户名查找用户偏好
     */
    @GetMapping("/findByYonghuming/{yonghuming}")
    public Result<Yonghupianhao> findByYonghuming(@PathVariable String yonghuming) {
        Yonghupianhao yonghupianhao = yonghupianhaoService.findByYonghuming(yonghuming);
        return Result.success(yonghupianhao);
    }

    /**
     * 保存或更新用户偏好
     */
    @PostMapping("/saveOrUpdate")
    public Result<Yonghupianhao> saveOrUpdate(@RequestBody Yonghupianhao yonghupianhao) {
        Yonghupianhao result = yonghupianhaoService.saveOrUpdatePreference(yonghupianhao);
        return Result.success(result);
    }
} 
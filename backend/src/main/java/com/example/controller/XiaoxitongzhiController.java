package com.example.controller;
import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.collection.CollectionUtil;
import cn.hutool.core.date.DatePattern;
import cn.hutool.core.io.IoUtil;
import cn.hutool.core.util.ObjectUtil;
import cn.hutool.core.util.StrUtil;
import cn.hutool.crypto.SecureUtil;
import cn.hutool.poi.excel.ExcelUtil;
import cn.hutool.poi.excel.ExcelWriter;
import com.example.common.Result;
import com.example.common.ResultCode;
import com.example.entity.Xiaoxitongzhi;
import com.example.exception.CustomException;
import com.example.service.XiaoxitongzhiService;
import com.example.utils.MapWrapperUtils;
import com.example.utils.jwt.JwtUtil;
import com.example.vo.XiaoxitongzhiVo;
import org.springframework.beans.BeanUtils;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.*;

import cn.hutool.poi.excel.ExcelReader;
import org.springframework.web.multipart.MultipartFile;
import java.util.function.Function;
import java.util.stream.Collectors;

@RestController
@RequestMapping(value = "/xiaoxitongzhi")
public class XiaoxitongzhiController {

    @Resource
    private XiaoxitongzhiService xiaoxitongzhiService;

    @PostMapping
    public Result<Xiaoxitongzhi> add(@RequestBody XiaoxitongzhiVo xiaoxitongzhi) {
		//yoxuxiaxnci
        xiaoxitongzhiService.add(xiaoxitongzhi);
        return Result.success(xiaoxitongzhi);
    }
	
	
    @GetMapping("/getExcel")
    public void getExcel(HttpServletResponse response) throws IOException {
        // 1. 生成excel
        Map<String, Object> row = new LinkedHashMap<>();
        row.put("gangweimingcheng","岗位名称");
        row.put("yonghuming","用户名");
        row.put("xingming","姓名");
        row.put("biaoti","标题");
        row.put("neirong","内容");
        row.put("tongzhishijian","通知时间");
        row.put("qiyehao","企业号");
        row.put("fuzeren","负责人");
        row.put("lianxidianhua","联系电话");
        

        row.put("addtime","添加时间");
        List<Map<String, Object>> list = CollUtil.newArrayList(row);
        List<Map<String, Object>> daochuexcellist = xiaoxitongzhiService.daochuexcel();
        for (Map<String, Object> map : daochuexcellist) {
            list.add(map);
        }
        // 2. 写excel
        ExcelWriter writer = ExcelUtil.getWriter(true);
        writer.write(list, true);
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet;charset=utf-8");
        response.setHeader("Content-Disposition","attachment;filename=chaoba.xlsx");
        ServletOutputStream out = response.getOutputStream();
        writer.flush(out, true);
        writer.close();
        IoUtil.close(System.out);
    }
	
	

    @PostMapping("/deleteList")
    public Result<Xiaoxitongzhi> deleteList(@RequestBody XiaoxitongzhiVo xiaoxitongzhi) {
        xiaoxitongzhiService.deleteList(xiaoxitongzhi.getList());
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Long id, @RequestParam String yonghuming) {
        // 验证用户权限，只能删除自己的消息
        Xiaoxitongzhi message = xiaoxitongzhiService.findById(id.intValue());
        if (message == null) {
            return Result.error(ResultCode.USER_NOT_EXIST_ERROR.code, "消息不存在");
        }
        if (!message.getYonghuming().equals(yonghuming)) {
            return Result.error(ResultCode.PARAM_ERROR.code, "无权限删除此消息");
        }
        xiaoxitongzhiService.delete(id);
        return Result.success();
    }

    @PutMapping
    public Result update(@RequestBody XiaoxitongzhiVo xiaoxitongzhi) {
        xiaoxitongzhiService.update(xiaoxitongzhi);
        return Result.success();
    }

    @GetMapping("/{id}")
    public Result<Xiaoxitongzhi> detail(@PathVariable Integer id) {
        Xiaoxitongzhi xiaoxitongzhi = xiaoxitongzhiService.findById(id);
        return Result.success(xiaoxitongzhi);
    }

    @GetMapping
    public Result<List<Xiaoxitongzhi>> all() {
        return Result.success(xiaoxitongzhiService.list());
    }

    @PostMapping("/page")
    public Result<XiaoxitongzhiVo> page(@RequestBody XiaoxitongzhiVo xiaoxitongzhiVo) {
        return Result.success(xiaoxitongzhiService.findPage(xiaoxitongzhiVo));
    }
    
    // 根据用户名查询消息通知
    @GetMapping("/user/{yonghuming}")
    public Result<List<Xiaoxitongzhi>> getMessagesByUsername(@PathVariable String yonghuming) {
        List<Xiaoxitongzhi> messages = xiaoxitongzhiService.getMessagesByUsername(yonghuming);
        return Result.success(messages);
    }
    
    // 标记消息为已读
    @PutMapping("/{id}/read")
    public Result markAsRead(@PathVariable Long id, @RequestParam String yonghuming) {
        // 验证用户权限，只能标记自己的消息
        Xiaoxitongzhi message = xiaoxitongzhiService.findById(id.intValue());
        if (message == null) {
            return Result.error(ResultCode.USER_NOT_EXIST_ERROR.code, "消息不存在");
        }
        if (!message.getYonghuming().equals(yonghuming)) {
            return Result.error(ResultCode.PARAM_ERROR.code, "无权限操作此消息");
        }
        xiaoxitongzhiService.markAsRead(id);
        return Result.success();
    }
	
	@PostMapping("/upload")
    public Result upload(@RequestParam("file") MultipartFile file) throws IOException {
        ExcelReader reader = ExcelUtil.getReader(file.getInputStream());
        List<Xiaoxitongzhi> xiaoxitongzhis = reader.readAll(Xiaoxitongzhi.class);
		
        xiaoxitongzhiService.saveBatch(xiaoxitongzhis);
        return Result.success();
    }
	
	//youupdt2login
}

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
import com.example.entity.Gangweixinxi;
import com.example.entity.Yonghupianhao;
import com.example.exception.CustomException;
import com.example.service.GangweixinxiService;
import com.example.service.YonghupianhaoService;
import com.example.utils.MapWrapperUtils;
import com.example.utils.jwt.JwtUtil;
import com.example.vo.GangweixinxiVo;
import org.springframework.beans.BeanUtils;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.*;

import cn.hutool.poi.excel.ExcelReader;
import org.springframework.web.multipart.MultipartFile;
import java.util.function.Function;
import java.util.stream.Collectors;
import com.example.vo.JobRecommendationVo;

@RestController
@RequestMapping(value = "/gangweixinxi")
public class GangweixinxiController {

    @Resource
    private GangweixinxiService gangweixinxiService;
    
    @Resource
    private YonghupianhaoService yonghupianhaoService;

    @PostMapping
    public Result<Gangweixinxi> add(@RequestBody GangweixinxiVo gangweixinxi) {
		//yoxuxiaxnci
        gangweixinxiService.add(gangweixinxi);
        return Result.success(gangweixinxi);
    }
	
	
    @GetMapping("/getExcel")
    public void getExcel(HttpServletResponse response) throws IOException {
        // 1. 生成excel
        Map<String, Object> row = new LinkedHashMap<>();
        row.put("gangweimingcheng","岗位名称");        row.put("gongzuodidian","工作地点");        row.put("gongzuoshijian","工作时间");        row.put("xuqiurenshu","需求人数");        row.put("xinzi","薪资");        row.put("gangweimiaoshu","岗位描述");        row.put("qiyehao","企业号");        row.put("qiyemingcheng","企业名称");        row.put("fuzeren","负责人");        row.put("lianxidianhua","联系电话");        

        row.put("addtime","添加时间");
        List<Map<String, Object>> list = CollUtil.newArrayList(row);
        List<Map<String, Object>> daochuexcellist = gangweixinxiService.daochuexcel();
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
    public Result<Gangweixinxi> deleteList(@RequestBody GangweixinxiVo gangweixinxi) {
        gangweixinxiService.deleteList(gangweixinxi.getList());
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Long id) {
        gangweixinxiService.delete(id);
        return Result.success();
    }

    @PutMapping
    public Result update(@RequestBody GangweixinxiVo gangweixinxi) {
        gangweixinxiService.update(gangweixinxi);
        return Result.success();
    }

    @GetMapping("/{id}")
    public Result<Gangweixinxi> detail(@PathVariable Integer id) {
        Gangweixinxi gangweixinxi = gangweixinxiService.findById(id);
        return Result.success(gangweixinxi);
    }

    @GetMapping
    public Result<List<Gangweixinxi>> all() {
        return Result.success(gangweixinxiService.list());
    }

    @PostMapping("/page")
    public Result<GangweixinxiVo> page(@RequestBody GangweixinxiVo gangweixinxiVo) {
        return Result.success(gangweixinxiService.findPage(gangweixinxiVo));
    }
	
	@PostMapping("/upload")
    public Result upload(@RequestParam("file") MultipartFile file) throws IOException {
        ExcelReader reader = ExcelUtil.getReader(file.getInputStream());
        List<Gangweixinxi> gangweixinxis = reader.readAll(Gangweixinxi.class);
		
        gangweixinxiService.saveBatch(gangweixinxis);
        return Result.success();
    }
	
	/**
	 * 智能推荐岗位
	 */
	@PostMapping("/recommend")
	public Result<List<Map<String, Object>>> recommend(@RequestBody JobRecommendationVo recommendationVo) {
		try {
			// 获取推荐结果
			List<Map<String, Object>> recommendations = gangweixinxiService.getJobRecommendations(
				recommendationVo.getGangweimingcheng(), 
				recommendationVo.getXinziMin(), 
				recommendationVo.getXinziMax(), 
				recommendationVo.getLimit()
			);
			
			// 保存用户偏好
			if (StrUtil.isNotBlank(recommendationVo.getYonghuming())) {
				Yonghupianhao preference = new Yonghupianhao();
				preference.setYonghuming(recommendationVo.getYonghuming());
				preference.setGangweileibie(recommendationVo.getGangweimingcheng());
				preference.setXinziMin(recommendationVo.getXinziMin());
				preference.setXinziMax(recommendationVo.getXinziMax());
				preference.setGongzuodidian(recommendationVo.getGongzuodidian());
				preference.setJingyan(recommendationVo.getJingyan());
				preference.setXueli(recommendationVo.getXueli());
				yonghupianhaoService.saveOrUpdatePreference(preference);
			}
			
			return Result.success(recommendations);
		} catch (Exception e) {
			return Result.error(ResultCode.ERROR.code, "推荐失败：" + e.getMessage());
		}
	}
	
	/**
	 * 根据岗位类别推荐
	 */
	@PostMapping("/recommendByCategory")
	public Result<List<Map<String, Object>>> recommendByCategory(@RequestBody Map<String, Object> params) {
		try {
			String gangweileibie = (String) params.get("gangweileibie");
			BigDecimal xinziMin = new BigDecimal(params.get("xinziMin").toString());
			BigDecimal xinziMax = new BigDecimal(params.get("xinziMax").toString());
			Integer limit = params.get("limit") != null ? Integer.parseInt(params.get("limit").toString()) : 10;
			
			List<Map<String, Object>> recommendations = gangweixinxiService.getRecommendationsByCategory(gangweileibie, xinziMin, xinziMax, limit);
			
			return Result.success(recommendations);
		} catch (Exception e) {
			return Result.error(ResultCode.ERROR.code, "推荐失败：" + e.getMessage());
		}
	}
	
	/**
	 * 获取用户偏好
	 */
	@GetMapping("/preference/{yonghuming}")
	public Result<Yonghupianhao> getUserPreference(@PathVariable String yonghuming) {
		Yonghupianhao preference = yonghupianhaoService.findByYonghuming(yonghuming);
		return Result.success(preference);
	}
	
	/**
	 * 记录岗位点击
	 */
	@PostMapping("/click/{gangweiId}")
	public Result recordClick(@PathVariable Integer gangweiId, @RequestParam String yonghuming) {
		try {
			// 这里可以添加记录用户点击岗位的逻辑
			// 用于后续的推荐算法优化
			return Result.success("记录成功");
		} catch (Exception e) {
			return Result.error(ResultCode.ERROR.code, "记录失败：" + e.getMessage());
		}
	}
	
	/**
	 * 记录岗位申请
	 */
	@PostMapping("/apply/{gangweiId}")
	public Result recordApply(@PathVariable Integer gangweiId, @RequestParam String yonghuming) {
		try {
			// 这里可以添加记录用户申请岗位的逻辑
			// 用于后续的推荐算法优化
			return Result.success("记录成功");
		} catch (Exception e) {
			return Result.error(ResultCode.ERROR.code, "记录失败：" + e.getMessage());
		}
	}
	
	//youupdt2login
}

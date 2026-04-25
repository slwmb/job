package com.example.controller;

import com.example.bo.AiChatRequestBO;
import com.example.common.JSONUtil;
import com.example.common.Result;
import com.example.service.AIConnectionService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import javax.validation.Valid;

/**
 * @author slwmb
 * @Description:
 *
 */
@Slf4j
@RestController
@RequestMapping("/aiconnection")
public class AIConnectionController {

    @Resource
    private AIConnectionService aiConnectionService;

    @PostMapping("/list")
    public Result AIConnection(@RequestBody @Valid AiChatRequestBO aiChatRequestBO){
        String userName = aiChatRequestBO.getUserName();
        String message = aiChatRequestBO.getMessage();

        String str = aiConnectionService.AIConnection(userName, message);

        String aiAnswer = JSONUtil.getAiAnswer(str);
//        log.info("answer的输出是：{}",aiAnswer);
        return Result.success(aiAnswer);
    }
}

package com.example.controller;

import com.baomidou.mybatisplus.extension.api.R;
import com.example.common.Result;
import com.example.common.config.Serve.SSEMsgType;
import com.example.common.config.Serve.SSEServer;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

/**
 * sse控制器
 *
 * @author slwmb
 * @date 2025/08/05
 *
 */
@Slf4j
@RestController
@RequestMapping("/sse")
public class SSEController {

    /**
     * ollama 聊天
     *
     * @param userId 用户id
     * @return {@link SseEmitter }
     */
    @GetMapping(path = "/connect", produces = {MediaType.TEXT_EVENT_STREAM_VALUE})
    public SseEmitter aiOllamaChat(@RequestParam String userId) {
        return SSEServer.connect(userId);
    }

    /**
     * 发送消息
     *
     * @param userId  用户id
     * @param message 消息
     * @return {@link Object }
     */
    @GetMapping("/sendMessage")
    public Object sendMessage(@RequestParam String userId, @RequestParam String message) {
        //理解为enum是对前面消息的说明,这里调用的是SSEServer类
        SSEServer.sendMessage(userId, message, SSEMsgType.MESSAGE);
        return Result.success();
    }

    /**
     * 发送消息全部
     *
     * @param message 消息
     * @return {@link Object }
     */
    @GetMapping("sendMessageAll")
    public Object sendMessageAll(@RequestParam String message){
        SSEServer.sendMessageToAllUsers(message);
        return Result.success();

    }


    /**
     * 对发送消息添加，即流式输出
     *
     * @param userId  用户id
     * @param message 消息
     * @return {@link Object }
     * @throws InterruptedException 中断异常
     */
    @GetMapping("/sendMessageAdd")
    public Object sendMessageAdd(@RequestParam String userId, @RequestParam String message) throws InterruptedException {

        /**
         * 这里就是使用了流式输出
         */
        for (int i = 0; i < 10; i++) {
            Thread.sleep(200);
            SSEServer.sendMessage(userId, message + "-" + i, SSEMsgType.ADD);
        }
        return Result.success();

    }


    /**
     * 停止SSE，停止推送消息
     *
     * @param userId 用户id
     * @return {@link Object }
     */
    @GetMapping("/stop")
    public Object stopServer(@RequestParam String userId) {
        SSEServer.stopServer(userId);
        return Result.success();
    }

    /**
     * 获得在线人数
     *
     * @return
     */
    @GetMapping("/getOnlineCounts")
    public Object getOnlineCounts() {
        return SSEServer.getOnlineCounts();
    }

}

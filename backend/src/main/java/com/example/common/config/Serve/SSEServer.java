package com.example.common.config.Serve;

import lombok.extern.slf4j.Slf4j;
import org.springframework.util.CollectionUtils;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.io.IOException;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.Consumer;

@Slf4j
public class SSEServer {

    /**
     * 使用map对象，关联用户id和sse的服务连接
     * 进阶提问1：SseEmitter 能不能放在Redis中和userId进行关联？
     * 进阶提问2：SseEmitter 如何在集群SpringBoot中存在
     */
    private static Map<String, SseEmitter> sseClients = new ConcurrentHashMap<>();

    /**
     * 用于统计当前总在线人数
     * 实现高效并发的常用工具
     */
    private static AtomicInteger onlineCounts = new AtomicInteger(0);

    /**
     * 连接
     *
     * @param userId 用户id
     * @return {@link SseEmitter }
     */
    public static SseEmitter connect(String userId) {
        // 设置超时时间，0代表永不过期；默认30秒，超时未完成任务则会抛出异常
        SseEmitter sseEmitter = new SseEmitter(0L);

        /**
         * 注册SSE的回调方法：
         * 1.在线
         * 2.错误
         * 3.超时
         */
        sseEmitter.onCompletion(completionCallback(userId));
        sseEmitter.onError(errorCallback(userId));
        sseEmitter.onTimeout(timeoutCallback(userId));

        /**
         * 关联用户ID和SSE服务连接
         */
        sseClients.put(userId, sseEmitter);
        log.info("当前创建新的SSE连接，用户ID为: {}", userId);

        /**
         * 在原来的基础上累加1
         */
        onlineCounts.getAndIncrement();

        return sseEmitter;
    }

    /**
     * @Description: 发送单条消息
     */
    public static void sendMessage(String userId, String message, SSEMsgType msgType) {
        /**
         * seeClient中的内容是不是空的（是否向该方法中传入了内容）
         */
        if (CollectionUtils.isEmpty(sseClients)) {
            return;
        }

        /**
         * 该Map中时候有该用户的uerID ,userID的作用就是明确向哪个用户推送内容
         */
        if (sseClients.containsKey(userId)) {
            SseEmitter sseEmitter = sseClients.get(userId);
            //83行，使用sendEmitterMessage推送消息
            sendEmitterMessage(sseEmitter, userId, message, msgType);
        }
    }

    /**
     * @Description: 发送消息给所有人
     */
    public static void sendMessageToAllUsers(String message) {
        if (CollectionUtils.isEmpty(sseClients)) {
            return;
        }

        sseClients.forEach((userId, sseEmitter) -> {
                    sendEmitterMessage(sseEmitter, userId, message, SSEMsgType.MESSAGE);
                }
        );
    }

    /**
     * @Description: 使用SseEmitter推送消息
     */
    public static void sendEmitterMessage(SseEmitter sseEmitter,
                                          String userId,
                                          String message,
                                          SSEMsgType msgType) {

        try {
            //链式编程
            SseEmitter.SseEventBuilder msg = SseEmitter.event()
                    .id(userId)//用户ID
                    .name(msgType.type)//消息类型
                    .data(message);//信息
            //发送信息
            sseEmitter.send(msg);
        } catch (IOException e) {
            //这里类似于Python中
            log.error("用户[{}]的消息推送发生异常！", userId);
            removeConnection(userId);
        }

    }

    /**
     * @Description: 主动切断，停止sse服务和客户端的连接
     */
    public static void stopServer(String userId) {
        if (CollectionUtils.isEmpty(sseClients)) {
            return;
        }

        SseEmitter sseEmitter = sseClients.get(userId);
        if (sseEmitter != null) {
            // complete 表示执行完毕，断开连接
            sseEmitter.complete();
            removeConnection(userId);
            log.info("连接关闭成功，被关闭的用户为 {}", userId);
        } else {
            log.warn("当前连接无需关闭，请不要重复操作");
        }

    }


    /**
     * @Description: SSE连接完成后的回调方法（关闭连接的时候调用）
     */
    private static Runnable completionCallback(String userId) {
        return () -> {
            log.info("SSE连接完成并结束，用户ID为: {}", userId);
            removeConnection(userId);
        };
    }

    /**
     * @Description: SSE连接超时的时候进行调用
     */
    private static Runnable timeoutCallback(String userId) {
        return () -> {
            log.info("SSE连接超时，用户ID为: {}", userId);
            removeConnection(userId);
        };
    }

    /**
     * @Description: SSE连接发生错误的时候进行调用
     */
    private static Consumer<Throwable> errorCallback(String userId) {
        return Throwable -> {
            log.info("SSE连接发生错误，用户ID为: {}", userId);
            removeConnection(userId);
        };
    }

    /**
     * @Description: 从整个SSE服务中移除用户连接
     */
    public static void removeConnection(String userId) {
        sseClients.remove(userId);
        log.info("SSE连接被移除，移除的用户ID为: {}", userId);

        /**
         * 用户断开连接后的累减
         */
        onlineCounts.getAndDecrement();
    }

    /**
     * @Description: 获得当前所有的会话总连接数（在线人数）
     */
    public static int getOnlineCounts() {
        return onlineCounts.intValue();
    }

}

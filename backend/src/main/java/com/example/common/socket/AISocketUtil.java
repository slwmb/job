package com.example.common.socket;

import lombok.extern.slf4j.Slf4j;
import org.apache.http.client.config.RequestConfig;
import org.apache.http.client.methods.CloseableHttpResponse;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.entity.ContentType;
import org.apache.http.entity.StringEntity;
import org.apache.http.impl.client.CloseableHttpClient;
import org.apache.http.impl.client.HttpClients;
import org.apache.http.util.EntityUtils;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.nio.charset.StandardCharsets;

/**
 * @author slwmb
 * @Description:
 */
@Slf4j
@Component
public class AISocketUtil {

    @Value("${socket.ip}")
    private String ip;

    @Value("${socket.port}")
    private String port;

    @Value("${socket.path}")
    private String path;

    public String practiceSocket(String userName, String message) {
        RequestConfig requestConfig = RequestConfig.custom()
                .setConnectTimeout(30000)
                .setSocketTimeout(120000)
                .setConnectionRequestTimeout(30000)
                .build();

        CloseableHttpClient httpCliet = HttpClients.custom().setDefaultRequestConfig(requestConfig).build();
        HttpPost httpPost = new HttpPost("http://" + ip + ":" + port + path);

        String token = "123456";
        httpPost.setHeader("X-API-Key",token);

//        String jsonBody = "{\"prompt\":\"你好，给我推荐一下现在的互联网岗位\",\"system_prompt\":\"你是一个专业求职助手\"}";
        String jsonBody = String.format(
                "{\"prompt\":\"%s\",\"system_prompt\":\"你是一个专业求职助手\"}",
                message
        );
        StringEntity requestEntity = new StringEntity(jsonBody, ContentType.APPLICATION_JSON.withCharset(StandardCharsets.UTF_8));

        httpPost.setEntity(requestEntity);

        /**
         * httpClient的配置和httpPost的组合
         *
         */
        String responseStr = "";
        try (CloseableHttpResponse response = httpCliet.execute(httpPost)) {

            int statusCode = response.getStatusLine().getStatusCode();
            if (response.getEntity() != null) {
                responseStr = EntityUtils.toString(response.getEntity(), StandardCharsets.UTF_8);
                log.info("大模型输出内容:{}",responseStr);
            }
            return responseStr;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return responseStr;
    }
}

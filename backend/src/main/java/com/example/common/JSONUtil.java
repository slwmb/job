package com.example.common;

/**
 * @author slwmb
 * @Description:
 */
import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import org.springframework.stereotype.Component;

@Component
public class JSONUtil {

    /**
     * 将 JSON 字符串 转为 实体类
     */
    public static <T> T toBean(String jsonStr, Class<T> clazz) {
        return JSON.parseObject(jsonStr, clazz);
    }

    /**
     * 将 JSON 字符串 转为 JSONObject
     */
    public static JSONObject toJsonObject(String jsonStr) {
        return JSON.parseObject(jsonStr);
    }

    /**
     * 从 JSON 字符串中 获取 String 类型值
     */
    public static String getString(String jsonStr, String key) {
        JSONObject json = JSON.parseObject(jsonStr);
        return json.getString(key);
    }

    /**
     * 从 JSON 字符串中 获取 内层data里的answer（专门解决你现在的问题！）
     */
    public static String getAiAnswer(String jsonStr) {
        JSONObject json = JSON.parseObject(jsonStr);
        return json.getJSONObject("data").getString("answer");
    }
}

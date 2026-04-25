package com.example.common.config;

import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.CorsRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;


/**
 * 跨域
 *
 * @author slwmb
 * @date 2025/07/28
 */
@Slf4j
@Configuration
public class CorsConfig implements WebMvcConfigurer {

    /**
     * Ctrl + i :使用快捷方法进行重写
     * 记住：是addCorsMapping方法
     * @param registry
     */
    @Override
    public void addCorsMappings(CorsRegistry registry) {

        //统一开发接口
        registry.addMapping("/**")
//                允许跨域访问（Origins白名单 ）,10为本地IP
                .allowedOrigins("*")
//                支持所有方法
                .allowedMethods("GET","POST","PUT","DELETE")
//                允许携带Headers
                .allowedHeaders("*")
//                支持携带Cookie信息
                .allowCredentials(false)
//                最大时长
                .maxAge(60 * 60);

    }
}

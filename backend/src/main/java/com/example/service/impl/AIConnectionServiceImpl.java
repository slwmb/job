package com.example.service.impl;

import com.example.common.socket.AISocketUtil;
import com.example.dao.AIConnectionDao;
import com.example.service.AIConnectionService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;

/**
 * @author slwmb
 * @Description:
 */
@Service
public class AIConnectionServiceImpl implements AIConnectionService {

    @Resource
    private AIConnectionDao aiConnectionDao;

    @Resource
    private AISocketUtil aiSocketUtil;

    @Override
    public String AIConnection(String userName, String message) {
        String str = aiSocketUtil.practiceSocket(userName, message);
        return str;
    }
}

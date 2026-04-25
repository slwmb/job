package com.example.bo;

/**
 * @author slwmb
 * @Description:
 */
import lombok.Data;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;

@Data
public class AiChatRequestBO {

    // 用户名（非空校验）
    @NotBlank(message = "用户名不能为空")
    @Size(min = 2, max = 50, message = "用户名长度必须在 2-50 位之间")
    private String userName;

    // 消息内容（非空校验）
    @NotBlank(message = "消息内容不能为空")
    @Size(min = 1, max = 500, message = "消息长度不能超过 500 个字符")
    private String message;
}

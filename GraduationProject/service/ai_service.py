from httpx import stream

from core.llm_client import llm_client
from utils.logger import logger
from utils.exceptions import AIClientError


import logging

# 确保 logger 已定义
logger = logging.getLogger(__name__)

class AIService:
    @staticmethod
    def ask_ai(prompt: str, system_prompt: str = None) -> str:
        try:
            if system_prompt is None:
                system_prompt = "你是一个专业、简洁的AI助手"

            # 调用AI接口
            response = llm_client.chat(prompt, system_prompt)
            return response

        # 捕获你自定义的AI异常
        except AIClientError as e:
            logger.error(f"AI客户端异常：{str(e)}")
            return "AI服务暂时不可用，请稍后再试"

        # 捕获所有其他异常（最关键！）
        except Exception as e:
            logger.error(f"AI服务未知异常：{str(e)}", exc_info=True)  # exc_info=True 打印完整堆栈
            return "服务异常，请稍后再试"
from openai import OpenAI, APIError, AuthenticationError
from config.settings import *
from utils.logger import logger
from utils.exceptions import AIConfigError, AIApiError

class LLMClient:
    _instance = None

    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
            cls._instance._init_client()
        return cls._instance

    def _init_client(self):
        try:
            self.client = OpenAI(
                api_key=AI_API_KEY,
                base_url=AI_BASE_URL,
                timeout=AI_TIMEOUT
            )
            logger.info("✅ AI模型客户端初始化成功")
        except AuthenticationError:
            raise AIConfigError("❌ AI密钥错误，请检查.env里的AI_API_KEY")
        except Exception as e:
            raise AIConfigError(f"❌ AI客户端初始化失败：{str(e)}")

    def chat(self, prompt: str, system_prompt: str = "你是一个专业的AI助手") -> str:
        try:
            logger.info(f"🤖 发送请求到AI模型：{prompt[:30]}...")
            response = self.client.chat.completions.create(
                model=AI_MODEL_NAME,
                messages=[
                    {"role": "system", "content": system_prompt},
                    {"role": "user", "content": prompt}
                ],
                max_tokens=AI_MAX_TOKENS,
                temperature=0.7
            )
            result = response.choices[0].message.content.strip()
            logger.info(f"✅ AI模型返回结果：{result[:30]}...")
            return result
        except APIError as e:
            raise AIApiError(f"AI接口调用失败：{e.message}")
        except Exception as e:
            raise AIApiError(f"AI请求异常：{str(e)}")

llm_client = LLMClient()
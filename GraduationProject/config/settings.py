import os
from dotenv import load_dotenv

# 加载.env文件
# load_dotenv(override=True)
load_dotenv(".env/.env.dev",override=True)


# AI模型配置
AI_BASE_URL = os.getenv("AI_BASE_URL")
AI_API_KEY = os.getenv("AI_API_KEY")
AI_MODEL_NAME = os.getenv("AI_MODEL_NAME")
AI_TIMEOUT = 30
AI_MAX_TOKENS = 2048

# 服务配置
SERVICE_HOST = os.getenv("SERVICE_HOST", "0.0.0.0")
SERVICE_PORT = int(os.getenv("SERVICE_PORT", 8000))
API_AUTH_KEY = os.getenv("API_AUTH_KEY")

# 校验配置
if not AI_API_KEY or not API_AUTH_KEY:
    raise ValueError("❌ 必须配置AI_API_KEY和API_AUTH_KEY！")
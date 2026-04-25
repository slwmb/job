from fastapi import FastAPI, HTTPException, Header
from pydantic import BaseModel
from service.ai_service import AIService
from utils.logger import logger
from utils.exceptions import AuthError
from config.settings import SERVICE_HOST, SERVICE_PORT, API_AUTH_KEY
from fastapi import Depends

# FastAPI实例
app = FastAPI(
    title="企业级AI大模型接口服务",
    description="支持外网访问、接口鉴权、多模型兼容",
    version="1.0.0"
)

# 跨域配置（允许前端/其他服务调用）
from fastapi.middleware.cors import CORSMiddleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # 生产环境改为具体域名，如["https://yourdomain.com"]
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# 请求体模型
class AIAskRequest(BaseModel):
    prompt: str                # 用户提问
    system_prompt: str | None = None  # 角色设定

# 鉴权依赖
async def check_auth(api_key: str = Header(None, alias="X-API-Key")):
    if not api_key or api_key != API_AUTH_KEY:
        raise AuthError("❌ 接口鉴权失败，请传入正确的X-API-Key")
    return True

# 健康检查接口（无需鉴权）
@app.get("/health", tags=["基础接口"])
async def health_check():
    return {
        "status": "running",
        "service": "AI大模型接口服务",
        "port": SERVICE_PORT
    }

# 核心AI问答接口（需要鉴权）
@app.post("/api/ai/ask", tags=["AI接口"])
def ask_ai(request: AIAskRequest, _ = Depends(check_auth)):
    try:
        answer = AIService.ask_ai(request.prompt, request.system_prompt)
        return {
            "code": 200,
            "message": "success",
            "data": {"answer": answer}
        }
    except Exception as e:
        logger.error(f"接口调用失败：{str(e)}")
        raise HTTPException(status_code=500, detail=f"服务异常：{str(e)}")

# 启动服务
if __name__ == "__main__":
    import uvicorn
    uvicorn.run(
        app="api.main:app",
        host=SERVICE_HOST,
        port=SERVICE_PORT,
        reload=True  # 开发环境用，生产环境关闭
    )
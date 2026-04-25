class AIClientError(Exception):
    """AI客户端基础异常"""
    pass

class AIApiError(AIClientError):
    """AI接口调用失败"""
    pass

class AIConfigError(AIClientError):
    """AI配置错误"""
    pass

class AuthError(Exception):
    """接口鉴权失败"""
    pass
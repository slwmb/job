# 消息通知功能修改说明

## 修改目标
将消息通知功能从显示所有消息改为只显示当前登录用户的消息通知。

## 修改内容

### 1. 后端修改

#### 1.1 控制器层 (XiaoxitongzhiController.java)
- 添加了新的接口 `/xiaoxitongzhi/user/{yonghuming}` 用于根据用户名查询消息
- 修改了删除接口，添加权限验证，确保用户只能删除自己的消息
- 添加了标记已读接口 `/xiaoxitongzhi/{id}/read`，添加权限验证

#### 1.2 服务层
- 在 `XiaoxitongzhiService.java` 接口中添加了新的方法声明
- 在 `XiaoxitongzhiServiceImpl.java` 实现类中实现了新的方法

#### 1.3 实体类 (Xiaoxitongzhi.java)
- 添加了 `isRead` 字段，用于标记消息是否已读
- 添加了对应的 getter 和 setter 方法

### 2. 前端修改

#### 2.1 MessageNotification.vue
- 修改了 `loadMessages()` 方法，使用新的API接口 `/api/xiaoxitongzhi/user/${username}`
- 修改了 `deleteMessage()` 方法，在删除时传递用户名参数进行权限验证
- 修改了 `markAsRead()` 方法，使用新的后端接口来标记消息为已读

### 3. 数据库修改

#### 3.1 添加字段
需要执行 `database/add_isread_field.sql` 脚本来添加 `isRead` 字段：

```sql
-- 为xiaoxitongzhi表添加isRead字段
ALTER TABLE `xiaoxitongzhi` ADD COLUMN `isRead` TINYINT(1) DEFAULT 0 COMMENT '是否已读：0-未读，1-已读';

-- 更新现有数据，将所有消息标记为未读
UPDATE `xiaoxitongzhi` SET `isRead` = 0 WHERE `isRead` IS NULL;
```

## 功能特性

### 1. 权限控制
- 用户只能查看自己的消息通知
- 用户只能删除自己的消息
- 用户只能标记自己的消息为已读

### 2. 消息状态管理
- 支持已读/未读状态
- 未读消息有特殊的视觉标识（信封图标和背景色）
- 可以手动标记消息为已读

### 3. 用户体验
- 消息按时间倒序排列（最新的在前）
- 支持刷新消息列表
- 响应式设计，支持移动端

## 使用方法

### 1. 部署步骤
1. 执行数据库脚本添加 `isRead` 字段
2. 重新编译并部署后端代码
3. 重新编译并部署前端代码

### 2. 用户操作
1. 用户登录后，在个人中心可以看到消息通知组件
2. 组件会自动加载当前用户的消息
3. 用户可以标记消息为已读或删除消息
4. 用户可以刷新消息列表

## 技术细节

### 1. API接口
- `GET /api/xiaoxitongzhi/user/{yonghuming}` - 获取指定用户的消息
- `PUT /api/xiaoxitongzhi/{id}/read?yonghuming={username}` - 标记消息为已读
- `DELETE /api/xiaoxitongzhi/{id}?yonghuming={username}` - 删除消息

### 2. 数据过滤
- 后端使用 MyBatis-Plus 的 LambdaQueryWrapper 进行数据过滤
- 根据 `yonghuming` 字段精确匹配当前用户
- 按 `addtime` 字段倒序排列

### 3. 安全性
- 所有操作都验证用户权限
- 防止用户操作其他用户的消息
- 使用参数化查询防止SQL注入

## 注意事项

1. 确保数据库中有 `isRead` 字段，否则已读/未读功能无法正常工作
2. 前端组件需要接收 `username` 属性来标识当前用户
3. 后端接口需要验证用户身份和权限
4. 建议在生产环境中添加更完善的用户认证和授权机制 
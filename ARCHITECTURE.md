# AI FullStack Demo - 架构图及说明

## 📐 系统架构图

```
┌─────────────────────────────────────────────────────────────┐
│                         用户浏览器                            │
│                    http://localhost:5173                     │
└────────────────────────┬────────────────────────────────────┘
                         │ HTTP/WebSocket
                         ▼
┌─────────────────────────────────────────────────────────────┐
│                      Nginx (可选)                            │
│                   反向代理/负载均衡                          │
└────────────────────────┬────────────────────────────────────┘
                         │
         ┌───────────────┴───────────────┐
         │                               │
         ▼                               ▼
┌─────────────────┐            ┌─────────────────┐
│  Vue3 前端       │            │  FastAPI 后端    │
│  :5173          │◄──────────►│  :8000          │
│                 │   REST API │                 │
│  - Login.vue    │            │  - app/main.py  │
│  - Items.vue    │            │  - API Routes   │
│  - Files.vue    │            │  - WebSocket    │
│  - Chat.vue     │            │                 │
└─────────────────┘            └────────┬────────┘
                                        │
                              ┌─────────┴─────────┐
                              │                   │
                              ▼                   ▼
                     ┌─────────────────┐  ┌──────────────┐
                     │   PostgreSQL    │  │  文件系统     │
                     │   :5432         │  │  /uploads    │
                     │                 │  │              │
                     │  - users        │  │  - images    │
                     │  - items        │  │  - docs      │
                     │  - files        │  │              │
                     └─────────────────┘  └──────────────┘
```

## 🔄 数据流图

### 认证流程
```
用户登录
   │
   ▼
输入用户名密码
   │
   ▼
发送 POST /api/auth/login
   │
   ▼
后端验证密码 (bcrypt)
   │
   ▼
生成 JWT Token
   │
   ▼
返回 Token 给前端
   │
   ▼
前端存储 Token (localStorage)
   │
   ▼
后续请求携带 Token
   │
   ▼
后端验证 Token 有效性
   │
   ▼
返回受保护资源
```

### CRUD 操作流程
```
用户操作界面
   │
   ▼
触发 Vue 组件事件
   │
   ▼
调用 Pinia Store Action
   │
   ▼
发送 Axios HTTP 请求
   │
   ▼
FastAPI Router 接收
   │
   ▼
依赖注入获取 DB Session
   │
   ▼
Service 层业务逻辑
   │
   ▼
SQLAlchemy ORM 操作
   │
   ▼
PostgreSQL 数据库
   │
   ▼
返回 JSON 响应
   │
   ▼
更新前端 UI
```

### WebSocket 通信流程
```
用户打开聊天页面
   │
   ▼
建立 WebSocket 连接
   │
   ▼
/app/ws/{user_id}
   │
   ▼
ConnectionManager 记录连接
   │
   ▼
用户发送消息
   │
   ▼
服务器解析消息类型
   │
   ├─► join_room  → 加入房间
   ├─► chat       → 广播/房间消息
   └─► notification → 个人消息
   │
   ▼
推送消息到目标客户端
   │
   ▼
前端接收并显示消息
```

## 🗂️ 目录结构详解

```
fullstack-demo/
│
├── backend/                        # 后端应用
│   ├── app/
│   │   ├── api/                   # API 路由层
│   │   │   ├── auth.py           # 认证相关接口
│   │   │   │   ├── register      # 用户注册
│   │   │   │   ├── login         # 用户登录
│   │   │   │   ├── get_me        # 获取当前用户
│   │   │   │   └── update_me     # 更新用户信息
│   │   │   │
│   │   │   ├── items.py          # 物品管理接口
│   │   │   │   ├── GET /items/   # 获取列表
│   │   │   │   ├── POST /items/  # 创建物品
│   │   │   │   ├── PUT /items/{id} # 更新物品
│   │   │   │   └── DELETE /items/{id} # 删除物品
│   │   │   │
│   │   │   ├── files.py          # 文件管理接口
│   │   │   │   ├── upload        # 上传文件
│   │   │   │   ├── list          # 文件列表
│   │   │   │   └── delete        # 删除文件
│   │   │   │
│   │   │   └── websocket.py      # WebSocket 端点
│   │   │       ├── connect       # 建立连接
│   │   │       ├── on_message    # 接收消息
│   │   │       └── disconnect    # 断开连接
│   │   │
│   │   ├── core/                 # 核心模块
│   │   │   ├── config.py         # 配置管理
│   │   │   │   ├── Settings      # Pydantic 配置类
│   │   │   │   └── settings      # 全局配置实例
│   │   │   │
│   │   │   └── database.py       # 数据库配置
│   │   │       ├── engine        # SQLAlchemy 引擎
│   │   │       ├── SessionLocal  # 会话工厂
│   │   │       └── get_db        # 依赖注入函数
│   │   │
│   │   ├── models/               # 数据模型层
│   │   │   └── __init__.py       # SQLAlchemy 模型
│   │   │       ├── User          # 用户模型
│   │   │       ├── Item          # 物品模型
│   │   │       └── File          # 文件模型
│   │   │
│   │   ├── schemas/              # Pydantic 模式
│   │   │   └── __init__.py       # 数据验证模式
│   │   │       ├── UserCreate    # 用户创建模式
│   │   │       ├── UserResponse  # 用户响应模式
│   │   │       ├── ItemCreate    # 物品创建模式
│   │   │       └── ...
│   │   │
│   │   ├── services/             # 业务逻辑层
│   │   │   ├── user_service.py   # 用户服务
│   │   │   │   ├── create        # 创建用户
│   │   │   │   ├── get_by_id     # 按 ID 查询
│   │   │   │   ├── update        # 更新用户
│   │   │   │   └── delete        # 删除用户
│   │   │   │
│   │   │   └── item_service.py   # 物品服务
│   │   │       └── CRUD 方法
│   │   │
│   │   ├── utils/                # 工具函数
│   │   │   └── security.py       # 安全相关
│   │   │       ├── hash_password # 密码哈希
│   │   │       ├── verify_password # 验证密码
│   │   │       ├── create_access_token # 创建 Token
│   │   │       └── decode_access_token # 解码 Token
│   │   │
│   │   └── main.py               # 应用入口
│   │       ├── app               # FastAPI 实例
│   │       ├── middleware        # 中间件配置
│   │       └── routers           # 路由注册
│   │
│   ├── requirements.txt          # Python 依赖
│   ├── .env.example              # 环境变量示例
│   └── Dockerfile                # Docker 镜像
│
├── frontend/                     # 前端应用
│   ├── src/
│   │   ├── api/                  # API 封装层
│   │   │   ├── auth.js           # 认证 API
│   │   │   ├── item.js           # 物品 API
│   │   │   └── file.js           # 文件 API
│   │   │
│   │   ├── router/               # 路由配置
│   │   │   └── index.js          # Vue Router
│   │   │       ├── routes        # 路由定义
│   │   │       └── guards        # 路由守卫
│   │   │
│   │   ├── stores/               # 状态管理
│   │   │   └── auth.js           # Pinia Store
│   │   │       ├── state         # 状态
│   │   │       ├── getters       # 计算属性
│   │   │       └── actions       # 动作
│   │   │
│   │   ├── utils/                # 工具函数
│   │   │   └── request.js        # Axios 封装
│   │   │       ├── interceptors  # 拦截器
│   │   │       └── error handling # 错误处理
│   │   │
│   │   ├── views/                # 页面组件
│   │   │   ├── Login.vue         # 登录页
│   │   │   ├── Register.vue      # 注册页
│   │   │   ├── Layout.vue        # 布局组件
│   │   │   ├── Items.vue         # 物品管理
│   │   │   ├── Files.vue         # 文件管理
│   │   │   ├── Chat.vue          # 实时聊天
│   │   │   └── Profile.vue       # 个人中心
│   │   │
│   │   ├── App.vue               # 根组件
│   │   ├── main.js               # 应用入口
│   │   └── style.css             # 全局样式
│   │
│   ├── index.html                # HTML 模板
│   ├── package.json              # Node 依赖
│   ├── vite.config.js            # Vite 配置
│   └── Dockerfile                # Docker 镜像
│
├── docker-compose.yml            # Docker 编排
├── README.md                     # 项目文档
├── ARCHITECTURE.md               # 架构文档（本文件）
└── volumes/                      # 数据卷
    ├── postgres/                 # PostgreSQL 数据
    └── data/                     # 上传文件
```

## 🔧 技术选型理由

### 为什么选择 FastAPI？
- ✅ 高性能（Starlette + Pydantic）
- ✅ 自动生成 OpenAPI 文档
- ✅ 基于 Python 类型提示
- ✅ 异步支持
- ✅ 易学易用

### 为什么选择 Vue 3？
- ✅ 组合式 API
- ✅ 更好的 TypeScript 支持
- ✅ 更小的打包体积
- ✅ 性能优化
- ✅ 活跃的生态系统

### 为什么选择 PostgreSQL？
- ✅ 开源免费
- ✅ 功能强大
- ✅ 支持复杂查询
- ✅ 扩展性好
- ✅ 社区活跃

### 为什么选择 Docker？
- ✅ 环境一致性
- ✅ 快速部署
- ✅ 易于扩展
- ✅ 隔离性好
- ✅ 版本控制

## 🎯 设计模式

### 后端架构模式
- **MVC 模式**: Model-View-Controller 变体
- **依赖注入**: 通过 FastAPI Depends
- **Repository 模式**: Service 层封装数据访问
- **DTO 模式**: Pydantic Schema 作为数据传输对象

### 前端架构模式
- **MVVM 模式**: Model-View-ViewModel
- **单向数据流**: Pinia 状态管理
- **组件化**: Vue 组件复用
- **关注点分离**: API/Store/Views 分层

## 🔐 安全机制

### 认证授权
1. JWT Token 无状态认证
2. Token 过期机制
3. 密码 bcrypt 加密
4. 路由守卫保护
5. CORS 跨域限制

### 数据安全
1. SQL 注入防护（ORM 参数化）
2. XSS 防护（Vue 自动转义）
3. CSRF 防护（Token 验证）
4. 文件上传验证
5. 输入数据验证（Pydantic）

## 📈 性能优化

### 后端优化
- 数据库连接池
- 异步 IO 操作
- 响应缓存
- 索引优化
- 查询优化

### 前端优化
- 按需加载
- 代码分割
- 静态资源缓存
- 防抖节流
- 虚拟滚动（大数据量时）

## 🚀 部署方案

### 开发环境
```bash
docker-compose up -d
```

### 生产环境建议
1. 使用 Nginx 反向代理
2. 启用 HTTPS
3. 配置 Gunicorn/Uvicorn workers
4. 使用 Redis 缓存
5. 配置日志收集
6. 实施监控告警
7. 定期备份数据

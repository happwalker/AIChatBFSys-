# FullStack AI Demo - 前后端分离架构示例

一个基于 **Vue3 + FastAPI + PostgreSQL** 的完整全栈应用示例，包含用户认证、CRUD 操作、文件上传和 WebSocket 实时通信等功能。

## 📁 项目结构

```
fullstack-demo/
├── backend/                 # FastAPI 后端
│   ├── app/
│   │   ├── api/            # API 路由
│   │   │   ├── auth.py     # 认证接口
│   │   │   ├── items.py    # 物品管理接口
│   │   │   ├── files.py    # 文件管理接口
│   │   │   └── websocket.py # WebSocket 端点
│   │   ├── core/           # 核心配置
│   │   │   ├── config.py   # 应用配置
│   │   │   └── database.py # 数据库连接
│   │   ├── models/         # 数据模型
│   │   ├── schemas/        # Pydantic 模式
│   │   ├── services/       # 业务逻辑层
│   │   ├── utils/          # 工具函数
│   │   └── main.py         # 应用入口
│   ├── requirements.txt    # Python 依赖
│   └── Dockerfile
├── frontend/               # Vue3 前端
│   ├── src/
│   │   ├── api/           # API 请求封装
│   │   ├── router/        # 路由配置
│   │   ├── stores/        # Pinia 状态管理
│   │   ├── utils/         # 工具函数
│   │   ├── views/         # 页面组件
│   │   ├── App.vue        # 根组件
│   │   └── main.js        # 应用入口
│   ├── package.json
│   └── Dockerfile
├── docker-compose.yml      # Docker 编排
└── README.md              # 项目文档
```

## ✨ 功能特性

### 1. 用户认证系统 🔐
- JWT Token 认证
- 用户注册/登录
- 密码加密存储（bcrypt）
- 自动 Token 续期
- 路由守卫保护

### 2. CRUD 操作 📝
- 物品列表展示
- 创建新物品
- 编辑物品信息
- 删除物品
- 权限控制（只能操作自己的物品）

### 3. 文件上传 📎
- 支持多种文件格式
- 文件大小限制（10MB）
- 文件类型验证
- 文件列表管理
- 唯一文件名生成

### 4. WebSocket 实时通信 💬
- 实时聊天室
- 房间功能
- 在线状态显示
- 断线重连
- 消息推送

## 🚀 快速开始

### 方式一：Docker 启动（推荐）

```bash
# 进入项目目录
cd fullstack-demo

# 启动所有服务
docker-compose up -d

# 查看日志
docker-compose logs -f
```

启动后访问：
- 前端：http://localhost:5173
- 后端 API：http://localhost:8000
- API 文档：http://localhost:8000/docs

### 方式二：本地开发

#### 后端启动

```bash
cd backend

# 创建虚拟环境
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate

# 安装依赖
pip install -r requirements.txt

# 复制环境配置
cp .env.example .env

# 启动服务
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

#### 前端启动

```bash
cd frontend

# 安装依赖
npm install

# 启动开发服务器
npm run dev
```

## 📊 技术栈

### 后端
- **FastAPI** - 高性能 Web 框架
- **SQLAlchemy** - ORM 框架
- **PostgreSQL** - 关系型数据库
- **Pydantic** - 数据验证
- **Python-JOSE** - JWT 认证
- **Passlib** - 密码加密
- **WebSockets** - 实时通信

### 前端
- **Vue 3** - 渐进式框架
- **Vite** - 构建工具
- **Pinia** - 状态管理
- **Vue Router** - 路由管理
- **Axios** - HTTP 客户端

### DevOps
- **Docker** - 容器化
- **Docker Compose** - 服务编排

## 🔑 API 接口

### 认证接口
| 方法 | 路径 | 描述 |
|------|------|------|
| POST | /api/auth/register | 用户注册 |
| POST | /api/auth/login | 用户登录 |
| GET | /api/auth/me | 获取当前用户 |
| PUT | /api/auth/me | 更新用户信息 |

### 物品管理
| 方法 | 路径 | 描述 |
|------|------|------|
| GET | /api/items/ | 获取物品列表 |
| GET | /api/items/mine | 获取我的物品 |
| GET | /api/items/{id} | 获取单个物品 |
| POST | /api/items/ | 创建物品 |
| PUT | /api/items/{id} | 更新物品 |
| DELETE | /api/items/{id} | 删除物品 |

### 文件管理
| 方法 | 路径 | 描述 |
|------|------|------|
| GET | /api/files/ | 获取文件列表 |
| POST | /api/files/upload | 上传文件 |
| DELETE | /api/files/{id} | 删除文件 |

### WebSocket
| 路径 | 描述 |
|------|------|
| /api/ws/{user_id} | WebSocket 连接 |

## 🧪 测试示例

### 使用 cURL 测试

```bash
# 注册用户
curl -X POST http://localhost:8000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"username":"test","email":"test@example.com","password":"123456"}'

# 登录获取 Token
curl -X POST http://localhost:8000/api/auth/login \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=test&password=123456"

# 创建物品（需要 Token）
curl -X POST http://localhost:8000/api/items/ \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"title":"Test Item","price":99.9,"quantity":10}'
```

## 🛠️ 常用命令

```bash
# Docker 相关
docker-compose up -d          # 后台启动
docker-compose down           # 停止服务
docker-compose ps             # 查看状态
docker-compose logs -f        # 查看日志
docker-compose restart        # 重启服务

# 数据库相关
docker exec -it demo_postgres psql -U postgres  # 进入数据库
```

## 📝 环境变量

### 后端环境变量 (.env)
```env
DATABASE_URL=postgresql://postgres:postgres123@localhost:5432/demo_db
SECRET_KEY=your-secret-key-change-in-production-2024
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30
MAX_FILE_SIZE=10485760
UPLOAD_DIR=static/uploads
```

## 🔒 安全特性

- ✅ 密码哈希存储（bcrypt）
- ✅ JWT Token 认证
- ✅ CORS 跨域配置
- ✅ 输入数据验证
- ✅ SQL 注入防护（ORM 参数化）
- ✅ 文件上传类型限制
- ✅ 文件大小限制
- ✅ 权限控制

## 📱 页面截图功能

1. **登录/注册页** - 美观的渐变背景
2. **物品管理页** - 完整的 CRUD 表格
3. **文件管理页** - 文件上传和列表
4. **实时聊天页** - WebSocket 聊天室
5. **个人中心页** - 用户信息展示

## 🎯 扩展建议

- [ ] 添加单元测试
- [ ] 集成 Elasticsearch 搜索
- [ ] 添加 Redis 缓存
- [ ] 实现角色权限系统
- [ ] 添加邮件通知
- [ ] 集成 CI/CD
- [ ] 添加监控和日志
- [ ] 实现 API 限流

## 📄 License

MIT License

## 👥 贡献

欢迎提交 Issue 和 Pull Request！

---

**注意**: 这是一个演示项目，生产环境请根据实际情况调整配置，特别是：
- 修改 `SECRET_KEY`
- 启用 HTTPS
- 配置生产数据库
- 设置合理的 CORS 策略
- 添加日志记录
- 实施备份策略

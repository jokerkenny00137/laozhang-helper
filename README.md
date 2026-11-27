# 老张工艺助手

一个面向机械工程专业学生和从业者的工艺知识展示站，以“25 年机加老师傅”的人设，用口语化方式介绍车铣钻磨、铸锻焊、热处理等加工工艺。

> 当前版本为**本地演示版**：对话功能使用内置关键词规则生成回复，不依赖任何外部智能体 API，也不需要密钥。原第三方平台调用相关代码已移除。

## 功能

- 本地模拟对话：内置车削、铣削、钻孔、热处理、45 钢、磨削、铸锻等主题的预设回答
- 液态玻璃风格 UI、粒子背景、主题切换
- 关于页、管理员登录页与后台设置面板
- 后台可切换主题、管理页面文案与展示图片（需部署 PHP 接口）

## 目录结构

```
.
├── index.html              # 首页（介绍 + 对话窗口）
├── about.html              # 介绍页
├── login.html              # 后台登录页
├── admin.html              # 后台管理页
├── css/                    # 样式
├── js/
│   ├── main.js             # 粒子背景、导航、主题
│   ├── chat.js             # 本地规则对话
│   ├── storage.js          # localStorage 封装
│   ├── storage-server.js   # 服务端配置读写
│   └── admin.js            # 后台逻辑
├── api/
│   ├── config.json         # 可公开展示的页面配置
│   ├── config.php          # 配置读写接口
│   ├── upload.php          # 后台上传接口
│   └── config.local.sample.php  # 本地配置模板
├── Dockerfile
├── docker-compose.yml
└── deploy.sh
```

## 本地运行

直接用浏览器打开 `index.html` 即可体验对话和页面展示。

若需要使用后台上传/配置保存功能，需要通过支持 PHP 的 Web 服务器部署，并完成以下配置：

1. 复制 `config.sample.js` 为 `config.js`，填入随机 Token。
2. 复制 `api/config.local.sample.php` 为 `api/config.local.php`，填入相同 Token。
3. 修改 `login.html` 中的演示账号密码为你自己的值。
4. 确保 `config.js`、`api/config.local.php`、`uploads/`、`api/uploads/` 不被提交到仓库。

Token 生成示例：

```bash
openssl rand -base64 32
```

## Docker 部署

```bash
docker build -t laozhang-helper .
docker run -d -p 8080:80 laozhang-helper
```

或使用仓库中的 `docker-compose.yml` / `deploy.sh`。

## 安全说明

- 仓库中不包含任何真实 API 密钥、管理员 Token、个人邮箱或服务器地址。
- 对话功能完全在浏览器本地运行，不会把输入发送到外部服务。
- 管理员登录页仅用于演示，正式部署前请务必修改默认账号密码。
- 上传目录和本地配置文件均已在 `.gitignore` 中排除。

## 许可证

MIT License

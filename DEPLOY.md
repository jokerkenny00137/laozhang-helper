# 部署指南

本项目是纯前端演示站，对话功能在浏览器本地运行，不依赖外部 API。

## 静态展示

将项目文件复制到任意静态 Web 目录（或 GitHub Pages / Netlify / Vercel），访问 `index.html` 即可。

## 完整功能（含后台上传）

需要 PHP 环境：

1. 复制 `config.sample.js` 为 `config.js`，设置随机 `AUTH_TOKEN`。
2. 复制 `api/config.local.sample.php` 为 `api/config.local.php`，设置相同 Token。
3. 修改 `login.html` 中的演示账号密码。
4. 确保 `uploads/` 和 `api/uploads/` 目录可写。
5. 使用 Web 服务器指向项目根目录。

## Docker

```bash
docker build -t laozhang-helper .
docker run -d -p 8080:80 laozhang-helper
```

或使用 `docker-compose.yml`：

```bash
docker-compose up -d
```

## 目录权限

```bash
chmod -R 755 .
chmod -R 777 uploads api/uploads
```

## 注意事项

- 不要提交 `config.js`、`api/config.local.php` 和上传目录中的文件。
- 正式部署前请修改后台演示账号密码。
- 本项目不连接任何外部智能体服务，无需配置 API Key。

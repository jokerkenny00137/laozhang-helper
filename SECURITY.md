# 安全与配置说明

当前仓库是公开演示版本，已移除所有真实密钥、Token、个人联系方式、服务器地址和外部智能体 API 调用。

## 1. 前端配置

```bash
cp config.sample.js config.js
```

编辑 `config.js`，将 `AUTH_TOKEN` 改为随机值：

```javascript
const AppConfig = {
  AUTH_TOKEN: 'replace-with-your-random-token'
};
```

`config.js` 已在 `.gitignore` 中排除，不要提交到公开仓库。

## 2. 后端配置

```bash
cp api/config.local.sample.php api/config.local.php
```

编辑 `api/config.local.php`，将 `auth_token` 改成与前端相同的值。该文件同样已被 `.gitignore` 排除。

## 3. 后台账号

`login.html` 中使用的是演示账号密码。正式部署前请修改为你自己的账号密码，并生成新的管理员 Token。

## 4. 对话功能

对话功能使用 `js/chat.js` 中的本地规则生成回复，不发起任何外部网络请求，也不需要配置 API Key。

## 5. 建议

- 使用 HTTPS 部署
- 不要开放不必要的后台入口
- 定期更换管理员 Token
- 不要将上传目录中的用户文件提交到仓库

## 6. 生成随机 Token

```bash
openssl rand -base64 32
```

/**
 * 配置文件模板
 * 使用方法：
 * 1. 复制此文件为 config.js
 * 2. 生成一个随机 Token 并填入 AUTH_TOKEN
 * 3. 确保 config.js 已加入 .gitignore，不要提交到公开仓库
 *
 * 当前版本的对话功能为纯本地演示，不再调用任何外部智能体 API。
 */

const AppConfig = {
  // 后端上传接口鉴权 Token（部署前必须修改）
  AUTH_TOKEN: 'replace-with-your-random-token'
};

if (typeof module !== 'undefined' && module.exports) {
  module.exports = AppConfig;
}

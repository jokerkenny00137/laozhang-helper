<?php
/**
 * API 本地配置模板
 * 使用方法：复制为 api/config.local.php 并填写真实 Token。
 * api/config.local.php 已被 .gitignore 忽略，请勿提交到公开仓库。
 */

return [
    // 必须与登录页/前端使用的管理员 Token 一致
    'auth_token' => 'replace-with-your-random-token',

    'upload_max_size' => 10 * 1024 * 1024,
    'allowed_image_types' => ['image/jpeg', 'image/png', 'image/gif', 'image/webp'],
    'allowed_audio_types' => ['audio/mpeg', 'audio/wav', 'audio/ogg', 'audio/aac'],
];

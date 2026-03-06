# 安全配置

---

## 1. 权限控制

### 配置文件权限

```bash
# 设置配置文件权限 (仅所有者可读写)
chmod 600 ~/.openclaw/openclaw.json

# 验证权限
ls -la ~/.openclaw/openclaw.json
# 应显示: -rw------- (600)
```

### 目录权限

```bash
# 设置目录权限
chmod 700 ~/.openclaw

# 递归设置
find ~/.openclaw -type d -exec chmod 700 {} \;
find ~/.openclaw -type f -exec chmod 600 {} \;
```

---

## 2. 工具白名单

### Agent 工具配置

```json5
// openclaw.json
{
  "tools": {
    "agentToAgent": {
      "enabled": true,
      "allow": ["main", "coding", "ops"]  // 仅允许指定 Agent 通信
    },
    "exec": {
      "allowlist": ["ls", "cat", "git"],  // 允许执行的命令
      "denyCommands": ["rm -rf", "sudo"]  // 禁止的命令
    }
  }
}
```

### Nodes 安全策略

```json5
{
  "gateway": {
    "nodes": {
      "denyCommands": [
        "camera.snap",
        "camera.clip",
        "screen.record",
        "calendar.add",
        "contacts.add",
        "reminders.add"
      ]
    }
  }
}
```

---

## 3. 敏感信息保护

### 配置脱敏

```json5
// ❌ 错误：明文存储
{
  "channels": {
    "feishu": {
      "accounts": {
        "default": {
          "appSecret": "lBYNKKmeY7nltGsFtnUOodsGEvQjWy6r"
        }
      }
    }
  }
}

// ✅ 正确：使用环境变量
{
  "channels": {
    "feishu": {
      "accounts": {
        "default": {
          "appSecret": "${FEISHU_APP_SECRET}"
        }
      }
    }
  }
}
```

### 环境变量配置

```bash
# ~/.zshrc 或 ~/.bashrc
export FEISHU_APP_SECRET="your-secret"
export OPENCLAW_GATEWAY_TOKEN="your-token"
```

### 敏感文件

```bash
# 不要提交到 Git
# .gitignore
openclaw.json
*.key
*.pem
.env
```

---

## 4. 网络安全

### 群组策略

```json5
{
  "channels": {
    "feishu": {
      "groupPolicy": "allowlist",  // 使用白名单
      "groupAllowlist": [
        "oc_25e8971cc716202703660ce51c390530"  // 允许的群
      ],
      "dmPolicy": "pairing"  // DM 需要配对
    }
  }
}
```

### 开放群组风险

```json5
// ⚠️ 风险配置
{
  "channels": {
    "feishu": {
      "groupPolicy": "open"  // 任何群都可以触发
    }
  }
}
```

**风险**：
- 陌生人可触发 Agent
- 可能被恶意利用
- 建议改为 `allowlist`

### Gateway 绑定

```json5
{
  "gateway": {
    "bind": "loopback"  // 仅本机访问
    // "bind": "0.0.0.0"  // ⚠️ 允许外部访问
  }
}
```

---

## 5. 安全审计

### 运行安全审计

```bash
# 完整审计
openclaw security audit

# 深度审计
openclaw security audit --deep
```

### 常见问题修复

| 问题 | 修复方法 |
|------|----------|
| 配置文件 world-readable | `chmod 600 ~/.openclaw/openclaw.json` |
| 开放群组策略 | 改为 `allowlist` |
| 无 Token 认证 | 配置 `gateway.auth.token` |
| 敏感工具暴露 | 配置 `denyCommands` |

---

## 6. 安全检查清单

```markdown
## 配置安全
- [ ] openclaw.json 权限 600
- [ ] Gateway Token 已配置
- [ ] 敏感信息使用环境变量

## 网络安全
- [ ] Gateway bind 为 loopback
- [ ] 群组使用 allowlist
- [ ] DM 使用 pairing

## 工具安全
- [ ] 危险命令在 denyCommands
- [ ] Agent 通信白名单配置

## 定期检查
- [ ] 每月运行 security audit
- [ ] 检查日志异常访问
- [ ] 更新依赖修复漏洞
```

---

## 7. 应急响应

### 发现安全问题时

```bash
# 1. 立即停止服务
openclaw gateway stop

# 2. 检查日志
openclaw logs | grep -i "unauthorized\|error\|attack"

# 3. 修改 Token
# 编辑 openclaw.json 更新 gateway.auth.token

# 4. 检查配置
openclaw security audit

# 5. 重启服务
openclaw gateway restart
```

---

_更新时间: 2026-03-01_

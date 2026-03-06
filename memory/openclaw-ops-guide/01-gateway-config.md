# Gateway 配置详解

---

## 1. 本地模式 vs 远程模式

### 本地模式 (默认)

```json5
// openclaw.json
{
  "gateway": {
    "port": 18789,
    "mode": "local",
    "bind": "loopback"  // 仅本机访问
  }
}
```

**特点**：
- 仅本机可访问
- 安全性高
- 适合个人使用

### 远程模式

```json5
{
  "gateway": {
    "port": 18789,
    "mode": "local",
    "bind": "0.0.0.0",  // 允许外部访问
    "auth": {
      "mode": "token",
      "token": "your-secure-token-here"
    }
  }
}
```

**⚠️ 安全警告**：
- 必须配置 Token 认证
- 建议配合防火墙限制访问 IP
- 生产环境推荐使用 Tailscale

---

## 2. 端口配置

### 默认端口

```json5
{
  "gateway": {
    "port": 18789  // 默认端口
  }
}
```

### 自定义端口

```bash
# 修改配置后重启
openclaw gateway restart

# 验证端口
lsof -i :18789
```

### 端口冲突处理

```bash
# 查找占用进程
lsof -i :18789

# 终止进程
kill -9 <PID>
```

---

## 3. 认证配置

### Token 认证 (推荐)

```json5
{
  "gateway": {
    "auth": {
      "mode": "token",
      "token": "fd053ccbab235f9f58dbdadece08798258dc93682d73141c"
    }
  }
}
```

**生成安全 Token**：

```bash
# 生成随机 Token
openssl rand -hex 32
```

### 无认证 (仅本地开发)

```json5
{
  "gateway": {
    "auth": {
      "mode": "none"
    }
  }
}
```

⚠️ **不推荐用于生产环境**

---

## 4. Tailscale 集成

### 启用 Tailscale

```json5
{
  "gateway": {
    "tailscale": {
      "mode": "on",
      "resetOnExit": false
    }
  }
}
```

### 配置步骤

```bash
# 1. 安装 Tailscale
brew install tailscale

# 2. 登录 Tailscale
tailscale up

# 3. 修改 openclaw.json 启用 Tailscale

# 4. 重启 Gateway
openclaw gateway restart
```

### 验证 Tailscale 连接

```bash
# 查看状态
openclaw status | grep Tailscale

# Tailscale 状态
tailscale status
```

---

## 5. 完整配置示例

```json5
{
  "gateway": {
    "port": 18789,
    "mode": "local",
    "bind": "loopback",
    "auth": {
      "mode": "token",
      "token": "your-secure-token"
    },
    "tailscale": {
      "mode": "off",
      "resetOnExit": false
    },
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

## 6. Gateway 服务管理

### LaunchAgent (macOS)

```bash
# 查看服务状态
openclaw status | grep "Gateway service"

# 安装服务
# (通常自动安装)

# 手动管理
launchctl list | grep openclaw
```

### 常用命令

```bash
# 启动
openclaw gateway start

# 停止
openclaw gateway stop

# 重启
openclaw gateway restart

# 查看状态
openclaw gateway status
```

---

## 7. Dashboard 访问

- **本地**: http://127.0.0.1:18789/
- **远程**: http://<your-ip>:18789/ (需配置 bind)

---

_更新时间: 2026-03-01_

# 系统配置

> OpenClaw 运行环境和系统设置

## 用户偏好

- ❌ **不允许系统休眠**
- ✅ **允许关闭屏幕**（省电）
- ✅ **OpenClaw 始终后台运行**

---

## 电源管理

### 当前状态

✅ OpenClaw 已配置 `caffeinate` 防止休眠

```bash
# 检查防休眠进程
ps aux | grep caffeinate

# 查看电源设置
pmset -g | grep sleep
```

### macOS 系统设置（建议手动配置）

1. **系统设置** → **锁定屏幕**
   - 使用电池/适配器时关闭显示器：**10分钟**

2. **系统设置** → **节能**
   - ❌ 取消勾选 **如果可能，让硬盘进入睡眠**
   - ❌ 取消勾选 **使用电池时略微调暗显示屏**

### 终端命令（需要 sudo 密码）

```bash
# 禁止系统休眠
sudo pmset -a sleep 0

# 允许 10 分钟后关闭屏幕
sudo pmset -a displaysleep 10

# 禁止硬盘休眠
sudo pmset -a disksleep 0

# 验证设置
pmset -g
```

---

## OpenClaw 服务管理

### 自动启动 ✅ 已配置

OpenClaw Gateway 已配置为 LaunchAgent 自动启动：

- **配置文件**: `~/Library/LaunchAgents/ai.openclaw.gateway.plist`
- **状态**: ✅ 已加载
- **端口**: 18789
- **行为**: `RunAtLoad` + `KeepAlive`（开机自启，崩溃重启）

### 管理命令

```bash
# 查看状态
openclaw gateway status

# 重启服务
openclaw gateway restart

# 停止服务
openclaw gateway stop

# 启动服务
openclaw gateway start

# 查看日志
tail -f ~/.openclaw/logs/gateway.log
```

### 服务特性

- ✅ **开机自启**: `RunAtLoad = true`
- ✅ **崩溃重启**: `KeepAlive = true`
- ✅ **防休眠**: `com.openclaw.caffeinate` 进程

---

## 定时任务

| 任务 | 时间 | Agent | 状态 |
|------|------|-------|------|
| AI 新闻搜集 | 每天 9:00 | daily | ✅ |

查看：
```bash
openclaw cron list
```

---

## 注意事项

- ⚠️ 禁止休眠会增加功耗（约 5-10W）
- ✅ 关闭屏幕可以省电
- 🔧 建议使用电源适配器时运行
- 📱 可以通过飞书随时唤醒 Agent
- 💾 已配置自动启动，重启电脑后 OpenClaw 会自动运行

---

## 故障排查

### Gateway 未运行

```bash
# 检查服务状态
openclaw gateway status

# 重启服务
openclaw gateway restart

# 查看日志
tail -f ~/.openclaw/logs/gateway.err.log
```

### 系统意外休眠

```bash
# 检查 caffeinate 进程
ps aux | grep caffeinate

# 如果没有，手动启动
openclaw gateway start  # 会自动启动 caffeinate
```

---

*Created: 2026-02-28*

# 监控诊断

---

## 1. 健康检查

### 快速检查

```bash
# 完整状态
openclaw status

# 简要状态
openclaw status --brief
```

### 状态输出解读

```
┌─────────────────┬──────────────────────────────────┐
│ Item            │ Value                            │
├─────────────────┼──────────────────────────────────┤
│ Dashboard       │ http://127.0.0.1:18789/          │ ← Web 控制台
│ OS              │ macos 26.3 (x64) · node 25.5.0   │ ← 系统信息
│ Gateway         │ local · reachable 17ms           │ ← 网关状态 (延迟)
│ Gateway service │ running (pid 25396)              │ ← 服务状态
│ Agents          │ 13 · sessions 28                 │ ← Agent/会话数
│ Heartbeat       │ 30m (main)                       │ ← 心跳间隔
└─────────────────┴──────────────────────────────────┘
```

### 关键指标

| 指标 | 健康值 | 异常处理 |
|------|--------|----------|
| Gateway reachable | < 100ms | 检查系统负载 |
| Sessions active | < 50 | 重启 Gateway |
| Memory cache | > 80% | 清理旧会话 |
| Gateway service | running | 重启服务 |

---

## 2. 日志分析

### 实时监控

```bash
# 实时日志
openclaw logs --follow

# 最近日志
openclaw logs --tail 100
```

### 日志搜索

```bash
# 搜索错误
openclaw logs | grep -i error

# 搜索特定 Agent
openclaw logs | grep "agent:ops"

# 搜索时间范围
openclaw logs | grep "2026-03-01 02:"
```

### 日志级别

| 级别 | 含义 | 关注度 |
|------|------|--------|
| ERROR | 错误 | ⚠️ 高 |
| WARN | 警告 | ⚡ 中 |
| INFO | 信息 | 📋 低 |
| DEBUG | 调试 | 🔍 仅调试时 |

### 常见日志问题

```bash
# 连接错误
[ERROR] WebSocket connection failed
# → 检查网络、Token

# 认证错误
[ERROR] Authentication failed
# → 检查 Token 配置

# 超时错误
[ERROR] Request timeout
# → 检查模型 API、网络
```

---

## 3. 故障排查命令

### 连通性检查

```bash
# Gateway 连通性
curl http://127.0.0.1:18789/health

# 端口检查
lsof -i :18789

# 网络连接
netstat -an | grep 18789
```

### 进程检查

```bash
# Node 进程
ps aux | grep node

# OpenClaw 进程
pgrep -f openclaw

# 进程详情
ps -p <PID> -o pid,ppid,%cpu,%mem,command
```

### 资源检查

```bash
# 内存
vm_stat  # macOS
free -h  # Linux

# CPU
top -l 1 | head -10

# 磁盘
df -h ~/.openclaw
```

### 配置验证

```bash
# JSON 语法检查
cat ~/.openclaw/openclaw.json | jq .

# 配置 Schema 验证
openclaw config schema
```

---

## 4. 故障排查清单

### Gateway 无法启动

```bash
# 1. 检查端口占用
lsof -i :18789

# 2. 检查配置语法
cat ~/.openclaw/openclaw.json | jq .

# 3. 检查日志
openclaw logs --tail 50

# 4. 尝试手动启动
openclaw gateway start

# 5. 检查权限
ls -la ~/.openclaw/
```

### Agent 不响应

```bash
# 1. 检查 Gateway 状态
openclaw status | grep Gateway

# 2. 检查渠道连接
openclaw status --deep | grep -A 5 Channels

# 3. 检查会话
openclaw status | grep Sessions

# 4. 检查日志错误
openclaw logs | grep -i error

# 5. 重启 Gateway
openclaw gateway restart
```

### 消息发送失败

```bash
# 1. 检查渠道配置
openclaw status --deep | grep -A 10 Feishu

# 2. 检查 Token
cat ~/.openclaw/openclaw.json | jq '.channels.feishu.accounts'

# 3. 检查网络
ping open.feishu.cn

# 4. 检查日志
openclaw logs | grep -i "feishu\|send"
```

### 性能问题

```bash
# 1. 检查资源使用
top -l 1 | head -15

# 2. 检查会话数
openclaw status | grep Sessions

# 3. 检查日志大小
du -sh ~/.openclaw/logs

# 4. 重启 Gateway
openclaw gateway restart
```

---

## 5. 诊断脚本

```bash
#!/bin/bash
# openclaw-diagnose.sh

echo "=== OpenClaw 诊断报告 ==="
echo "时间: $(date)"
echo ""

echo "1. 版本信息"
openclaw version
echo ""

echo "2. Gateway 状态"
openclaw status | grep -A 2 Gateway
echo ""

echo "3. 服务状态"
openclaw status | grep "Gateway service"
echo ""

echo "4. 端口检查"
lsof -i :18789 | head -5
echo ""

echo "5. 内存使用"
ps aux | grep node | grep -v grep | head -3
echo ""

echo "6. 磁盘使用"
du -sh ~/.openclaw
echo ""

echo "7. 最近错误"
openclaw logs --tail 20 | grep -i error
echo ""

echo "=== 诊断完成 ==="
```

---

## 6. 监控建议

### 定期检查

| 检查项 | 频率 | 命令 |
|--------|------|------|
| Gateway 状态 | 每小时 | `openclaw status` |
| 错误日志 | 每天 | `openclaw logs \| grep ERROR` |
| 磁盘空间 | 每周 | `du -sh ~/.openclaw` |
| 安全审计 | 每月 | `openclaw security audit` |

### 告警配置

可通过 Cron + 消息发送实现简单告警：

```bash
# 检查 Gateway 状态并发送告警
#!/bin/bash
if ! openclaw status | grep -q "running"; then
  # 发送告警到飞书
  curl -X POST "your-webhook-url" -d '{"msg":"Gateway 异常"}'
fi
```

---

_更新时间: 2026-03-01_

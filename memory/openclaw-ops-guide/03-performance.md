# 性能优化

---

## 1. 日志管理

### 查看日志

```bash
# 实时日志
openclaw logs --follow

# 最近 N 行
openclaw logs --tail 100

# 搜索日志
openclaw logs | grep -i error
```

### 日志位置

```
~/.openclaw/logs/
├── gateway.log       # Gateway 日志
├── channel-*.log     # 渠道日志
└── agent-*.log       # Agent 日志
```

### 日志轮转

```bash
# 手动清理旧日志 (保留 7 天)
find ~/.openclaw/logs -name "*.log" -mtime +7 -delete

# 压缩旧日志
find ~/.openclaw/logs -name "*.log" -mtime +3 -exec gzip {} \;
```

---

## 2. 内存优化

### 检查内存使用

```bash
# Node 进程内存
ps aux | grep node | head -5

# 系统内存
vm_stat  # macOS
free -h  # Linux
```

### 优化配置

```json5
// openclaw.json
{
  "session": {
    "dmScope": "per-channel-peer"  // DM 会话范围
  },
  "memory": {
    "maxSessions": 100  // 最大会话数
  }
}
```

### 清理会话

```bash
# 查看会话数
openclaw status | grep Sessions

# 重启 Gateway 清理旧会话
openclaw gateway restart
```

---

## 3. 响应速度优化

### 模型选择

| 模型 | 用途 | 速度 |
|------|------|------|
| glm-5 | 复杂任务 | 中等 |
| glm-4.7 | 日常任务 | 快 |
| glm-4.7-flash | 简单任务 | 最快 |

### 配置优化

```json5
{
  "agents": {
    "list": [
      {
        "id": "daily",
        "model": "zai/glm-4.7-flash"  // 日常助手用轻量模型
      }
    ]
  }
}
```

### 缓存配置

```bash
# 查看缓存状态
openclaw status | grep cache

# 清理缓存 (如需要)
rm -rf ~/.openclaw/cache/*
```

---

## 4. Cron 任务配置

### 添加 Cron 任务

```json5
// openclaw.json
{
  "cron": {
    "jobs": [
      {
        "id": "daily-summary",
        "schedule": "0 22 * * *",  // 每天 22:00
        "action": "memory-summary",
        "enabled": true
      }
    ]
  }
}
```

### 常用 Cron 表达式

| 表达式 | 含义 |
|--------|------|
| `0 22 * * *` | 每天 22:00 |
| `0 20 * * 6` | 每周六 20:00 |
| `*/30 * * * *` | 每 30 分钟 |
| `0 0 1 * *` | 每月 1 日 00:00 |

### 管理 Cron 任务

```bash
# 查看任务列表
openclaw cron list

# 手动触发
openclaw cron run <job-id>

# 启用/禁用
openclaw cron enable <job-id>
openclaw cron disable <job-id>
```

---

## 5. 性能监控

### 状态检查

```bash
# 完整状态
openclaw status

# 深度检查
openclaw status --deep
```

### 关键指标

| 指标 | 说明 | 健康值 |
|------|------|--------|
| Gateway reachable | 网关可达 | < 50ms |
| Sessions active | 活跃会话 | < 50 |
| Memory cache | 缓存命中率 | > 80% |

### 性能问题排查

```bash
# 1. 检查响应时间
openclaw status | grep reachable

# 2. 检查会话数
openclaw status | grep Sessions

# 3. 检查日志错误
openclaw logs | grep -i "error\|timeout\|slow"

# 4. 重启 Gateway
openclaw gateway restart
```

---

## 6. 优化建议

### 硬件建议

| 配置项 | 最低 | 推荐 |
|--------|------|------|
| CPU | 2 核 | 4 核+ |
| 内存 | 4 GB | 8 GB+ |
| 磁盘 | 10 GB | 50 GB+ SSD |

### 软件优化

1. **使用轻量模型处理简单任务**
2. **定期清理日志和缓存**
3. **合理配置会话数**
4. **使用 Cron 定时任务代替轮询**

---

_更新时间: 2026-03-01_

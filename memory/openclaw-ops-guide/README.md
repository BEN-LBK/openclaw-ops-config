# OpenClaw 运维配置指南

> 本指南整理自实战经验，涵盖部署、升级、优化、安全、监控等核心运维场景。

---

## 📚 目录

| 章节 | 文件 | 内容 |
|------|------|------|
| 1. Gateway 配置 | [01-gateway-config.md](./01-gateway-config.md) | 本地/远程模式、端口、认证、Tailscale |
| 2. 升级维护 | [02-upgrade-maintenance.md](./02-upgrade-maintenance.md) | 版本升级、配置迁移、备份恢复 |
| 3. 性能优化 | [03-performance.md](./03-performance.md) | 日志管理、内存优化、Cron 配置 |
| 4. 安全配置 | [04-security.md](./04-security.md) | 权限控制、工具白名单、敏感信息 |
| 5. 监控诊断 | [05-monitoring.md](./05-monitoring.md) | 健康检查、日志分析、故障排查 |

---

## 🚀 快速参考

### 常用命令

```bash
# 查看状态
openclaw status

# 查看 Gateway 服务状态
openclaw gateway status

# 重启 Gateway
openclaw gateway restart

# 查看日志
openclaw logs --follow

# 版本检查
openclaw version
npm view openclaw version

# 安全审计
openclaw security audit
```

### 配置文件位置

```
~/.openclaw/
├── openclaw.json          # 主配置文件
├── workspace-*/           # 各 Agent 工作空间
└── agents/               # Agent 程序目录
```

### 当前版本

- OpenClaw: 2026.2.26
- Node: 25.5.0
- 模型: GLM-5 系列 (智谱 AI)

---

## 📅 更新记录

| 日期 | 版本 | 更新内容 |
|------|------|----------|
| 2026-03-01 | v1.0 | 初始版本，整理运维经验 |

---

_🦞 OpenClaw 运维指南 - 由 ops agent 维护_

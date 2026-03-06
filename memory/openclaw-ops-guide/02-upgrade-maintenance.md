# 升级维护流程

---

## 1. 版本升级步骤

### 检查当前版本

```bash
# 当前安装版本
openclaw version

# npm 最新版本
npm view openclaw version

# 查看版本历史
npm view openclaw time --json | tail -20
```

### 升级前准备

```bash
# 1. 备份配置
cp ~/.openclaw/openclaw.json ~/.openclaw/openclaw.json.backup

# 2. 同步到 GitHub
cd /tmp/openclaw-unified && git add -A && git commit -m "备份：升级前" && git push

# 3. 记录当前版本
echo "升级前版本: $(openclaw version)" >> ~/.openclaw/upgrade.log
```

### 执行升级

```bash
# 升级 OpenClaw
npm update -g openclaw

# 验证新版本
openclaw version

# 重启 Gateway
openclaw gateway restart
```

### 升级后验证

```bash
# 检查状态
openclaw status

# 检查日志
openclaw logs --tail 50

# 测试 Agent 响应
# 在飞书群 @Claw 发送测试消息
```

---

## 2. 配置迁移

### 配置文件结构

```
~/.openclaw/
├── openclaw.json          # 主配置 (版本升级可能需要调整)
├── workspace-*/           # 工作空间 (通常不变)
└── agents/               # Agent 程序 (通常不变)
```

### 新版本配置变更

```bash
# 查看配置 Schema
openclaw config schema

# 对比配置差异
diff ~/.openclaw/openclaw.json.backup ~/.openclaw/openclaw.json
```

### 常见配置迁移

| 场景 | 操作 |
|------|------|
| 新增字段 | 参考 Schema 添加 |
| 废弃字段 | 删除并替换为新字段 |
| 默认值变更 | 检查是否需要显式设置 |

---

## 3. 备份恢复

### 备份策略

```bash
# 完整备份
tar -czvf openclaw-backup-$(date +%Y%m%d).tar.gz ~/.openclaw/

# 仅配置备份
cp ~/.openclaw/openclaw.json ~/.openclaw/backups/openclaw-$(date +%Y%m%d).json
```

### GitHub 自动备份

```bash
# 同步脚本 (可加入 cron)
#!/bin/bash
cd /tmp/openclaw-unified
git pull
for dir in workspace workspace-*; do
  rsync -av ~/.openclaw/$dir/ $dir/ --exclude '.git'
done
git add -A
git commit -m "自动备份: $(date +%Y-%m-%d)"
git push
```

### 恢复步骤

```bash
# 从备份恢复
tar -xzvf openclaw-backup-20260301.tar.gz -C ~/

# 从 GitHub 恢复
cd /tmp
git clone https://github.com/BEN-LBK/openclaw-unified
rsync -av openclaw-unified/workspace*/ ~/.openclaw/

# 重启
openclaw gateway restart
```

---

## 4. 常见问题处理

### 升级后无法启动

```bash
# 检查日志
openclaw logs --tail 100

# 检查配置
openclaw config validate

# 回退版本
npm install -g openclaw@2026.2.25
openclaw gateway restart
```

### 配置不兼容

```bash
# 使用 Schema 验证
openclaw config schema > schema.json
# 对比配置与 Schema

# 重置为默认配置
mv ~/.openclaw/openclaw.json ~/.openclaw/openclaw.json.old
openclaw config init
```

### 服务未运行

```bash
# 检查服务状态
openclaw gateway status

# 手动启动
openclaw gateway start

# 检查端口占用
lsof -i :18789
```

### Agent 不响应

```bash
# 检查会话
openclaw status | grep Sessions

# 检查渠道连接
openclaw status --deep

# 重启 Gateway
openclaw gateway restart
```

---

## 5. 升级检查清单

```markdown
## 升级前
- [ ] 备份 openclaw.json
- [ ] 同步到 GitHub
- [ ] 记录当前版本
- [ ] 阅读 CHANGELOG

## 升级中
- [ ] 执行 npm update -g openclaw
- [ ] 验证新版本

## 升级后
- [ ] 检查 openclaw status
- [ ] 检查日志无错误
- [ ] 测试 Agent 响应
- [ ] 更新配置 (如需要)
- [ ] 重启 Gateway
- [ ] 汇报升级结果
```

---

## 6. 定期维护任务

| 任务 | 频率 | 命令 |
|------|------|------|
| 版本检查 | 每周六 | `npm view openclaw version` |
| 配置备份 | 每次变更 | `git commit` |
| 日志清理 | 每月 | 手动清理 |
| 安全审计 | 每月 | `openclaw security audit` |

---

_更新时间: 2026-03-01_

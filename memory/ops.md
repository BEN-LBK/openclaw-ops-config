# 运维配置

## 定期任务

| 任务 | 时间 | 状态 |
|------|------|------|
| OpenClaw 版本检查 | 每周六 20:00-23:00 | ✅ 已配置 |
| 记忆总结 | 每天 22:00-23:00 | ✅ 已配置 |
| GitHub 同步 | 变更后手动/自动 | ✅ 已配置 |

## 当前版本

- OpenClaw: 2026.2.26 (最新)
- Node: 25.5.0
- OS: macOS 26.3

## 超时配置

- 默认超时: 60 秒 (2026-03-05 更新)

## 仓库地址

- 统一配置仓库: https://github.com/BEN-LBK/openclaw-unified

---

## ⚠️ openclaw.json 修改规则

**修改配置文件前必须遵守以下流程：**

### 1. 先展示 DIFF
```
--- 当前配置
+++ 修改后配置
- 删除的内容
+ 新增的内容
```

### 2. 等待用户确认
- 用户确认 "没问题" / "可以" / "确认" 后才能写入

### 3. 写入前先备份
- 提交当前配置到 GitHub 做好备份
- 这样出问题可以快速还原

### 4. 谨慎添加新字段
- 对于不存在的字段要谨慎
- 参考 OpenClaw 文档确认字段是否有效
- 不确定时先询问用户

### 5. 新增 Agent 参考
- 参考已有 agent 的配置格式
- 使用 `config/AGENT_TEMPLATE.md` 模板

---

## ⚠️ Gateway 重启规则

**每次重启 Gateway 后必须汇报：**

```
✅ Gateway 重启成功

重启时间: YYYY-MM-DD HH:MM
状态: 运行中
PID: xxxxx
```

**汇报方式**: 使用 message tool 发送到运维群

---

## ⚠️ 新增 Agent 流程

### 步骤 1: 先提示用户
```
收到新增 Agent 请求，请提供：
1. Agent ID（小写字母，如 novel）
2. Agent 名称（如 小说专家）
3. 要绑定的飞书群 ID
```

### 步骤 2: 等用户提供群组 ID
- 群组 ID 格式: `oc_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`
- 获取方式: 在群里 @Claw 发消息，查看日志

### 步骤 3: 展示完整配置 DIFF
- openclaw.json 4 处修改
- main/AGENTS.md 1 处修改
- main/memory/agents.md 2 处修改
- 新 workspace 文件内容

### 步骤 4: 等待确认后执行
- 备份当前配置到 GitHub
- 写入新配置
- 重启 Gateway
- **汇报重启成功**

---

## 完整修改清单

新增 Agent 需要修改 7 个地方：

| # | 文件 | 修改内容 |
|---|------|----------|
| 1 | `openclaw.json` | agents.list 添加 |
| 2 | `openclaw.json` | bindings 添加 |
| 3 | `openclaw.json` | tools.agentToAgent.allow 添加 |
| 4 | `openclaw.json` | main.subagents.allowAgents 添加 |
| 5 | `~/.openclaw/workspace/AGENTS.md` | Session Key 表格添加 |
| 6 | `~/.openclaw/workspace/memory/agents.md` | Agent 列表 + 群组绑定添加 |
| 7 | `~/.openclaw/workspace-[agent-id]/` | 创建完整 workspace |

---

_最后更新: 2026-03-01_

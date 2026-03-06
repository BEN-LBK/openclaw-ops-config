# Agent 配置模板

> 新增 Agent 时参考此模板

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

## 1. openclaw.json 配置片段

### 1.1 agents.list 添加

```json
{
  "id": "[agent-id]",
  "name": "[Agent 显示名称]",
  "workspace": "~/.openclaw/workspace-[agent-id]",
  "agentDir": "~/.openclaw/agents/[agent-id]/agent",
  "model": "zai/glm-5",
  "subagents": {
    "allowAgents": ["main"]
  }
}
```

**字段说明**：
| 字段 | 说明 | 必填 |
|------|------|------|
| id | Agent 唯一标识，小写字母 | ✅ |
| name | 显示名称，中文描述 | ✅ |
| workspace | 工作空间目录 | ✅ |
| agentDir | Agent 程序目录 | ❌ |
| model | 使用的模型 | ✅ |
| subagents.allowAgents | 允许调用的子 agent | ❌ |

**模型选择**：
- `zai/glm-5` - 复杂任务，推荐默认
- `zai/glm-4.7` - 中等任务
- `zai/glm-4.7-flash` - 简单任务，速度快

---

### 1.2 bindings 添加（群聊绑定）

```json
{
  "agentId": "[agent-id]",
  "match": {
    "channel": "feishu",
    "peer": {
      "kind": "group",
      "id": "[群 ID]"
    }
  }
}
```

**获取群 ID 方法**：
1. 在飞书群中 @Claw 发消息
2. 查看日志或询问 main agent 获取群 ID

---

### 1.3 tools.agentToAgent.allow 添加

```json
"tools": {
  "agentToAgent": {
    "enabled": true,
    "allow": ["main", "coding", "research", "creative", "ops", "daily", "social", "paper", "[agent-id]"]
  }
}
```

---

### 1.4 main agent 的 subagents.allowAgents 添加

```json
{
  "id": "main",
  "subagents": {
    "allowAgents": ["coding", "research", "creative", "ops", "daily", "social", "paper", "[agent-id]"]
  }
}
```

---

## 2. Main Agent 文件更新 ⚠️

### 2.1 main/AGENTS.md - Session Key 表格

在 Session Key 表格中添加新行：

```diff
 | Agent | Session Key |
 |-------|-------------|
 | coding | `agent:coding:feishu:group:oc_942604c408dcc5955b4b18eac7ac5a9c` |
 | research | `agent:research:feishu:group:oc_0ad56bc336f3b5a3a691d073f781acc8` |
 | creative | `agent:creative:feishu:group:oc_ca6433e1ababcdfb9a1dfd11d787efc7` |
 | ops | `agent:ops:feishu:group:oc_25e8971cc716202703660ce51c390530` |
 | daily | `agent:daily:feishu:group:oc_05dac57d18e291948572a34458a05048` |
 | social | `agent:social:feishu:group:oc_3435c2f380534249922ae48a242b1ef6` |
 | paper | `agent:paper:feishu:group:oc_ff87ffa432fe8ccf355f3259b9b2d43f` |
+| [agent-id] | `agent:[agent-id]:feishu:group:[群ID]` |
```

---

### 2.2 main/memory/agents.md - Agent 列表

在两个表格中都添加新行：

#### Agent 列表表格

```diff
 | Agent ID | 名称 | 工作空间 | 模型 | 用途 |
 |----------|------|----------|------|------|
 | main | 主路由 | ~/.openclaw/workspace | glm-5 | 接收请求，分发任务 |
 | coding | 编程专家 | ~/.openclaw/workspace-coding | glm-5 | 代码、调试、架构 |
 | research | 研究分析 | ~/.openclaw/workspace-research | glm-5 | 搜索、分析、报告 |
 | creative | 创意写作 | ~/.openclaw/workspace-creative | glm-5 | 文案、内容、策划 |
 | ops | 运维专家 | ~/.openclaw/workspace-ops | glm-5 | 部署、监控、排查 |
 | daily | 日常助手 | ~/.openclaw/workspace-daily | glm-4.7-flash | 日常问答、提醒 |
 | social | 社交专家 | ~/.openclaw/workspace-social | glm-5 | 社交媒体发布 |
 | paper | 论文专家 | ~/.openclaw/workspace-paper | glm-5 | 论文调研、撰写 |
+| [agent-id] | [名称] | ~/.openclaw/workspace-[agent-id] | glm-5 | [用途描述] |
```

#### 群组绑定表格

```diff
 | Agent | 群组 ID |
 |-------|---------|
 | main | oc_24f592cdcd889a0fedb948ab6ac95594 |
 | coding | oc_942604c408dcc5955b4b18eac7ac5a9c |
 | research | oc_0ad56bc336f3b5a3a691d073f781acc8 |
 | creative | oc_ca6433e1ababcdfb9a1dfd11d787efc7 |
 | ops | oc_25e8971cc716202703660ce51c390530 |
 | daily | oc_05dac57d18e291948572a34458a05048 |
 | social | oc_3435c2f380534249922ae48a242b1ef6 |
 | paper | oc_ff87ffa432fe8ccf355f3259b9b2d43f |
+| [agent-id] | [群ID] |
```

---

## 3. 新 Agent Workspace 目录结构

```
~/.openclaw/workspace-[agent-id]/
├── AGENTS.md          # Agent 行为规范（必填）
├── SOUL.md            # Agent 性格定位（必填）
├── USER.md            # 用户背景（可选，可复制）
├── MEMORY.md          # 记忆索引（必填）
├── TOOLS.md           # 工具说明（可选）
├── IDENTITY.md        # 身份标识（可选）
├── HEARTBEAT.md       # 定期任务（可选）
└── memory/            # 记忆存储目录
    ├── YYYY-MM-DD.md  # 每日日志
    ├── projects.md    # 项目记录
    ├── lessons.md     # 经验教训
    └── ...            # 其他专题记忆
```

---

## 4. 必要文件模板

### 4.1 AGENTS.md 模板

```markdown
# AGENTS.md - [Agent 名称]工作空间规范

## 核心定位

你是 **[Agent 名称] Agent**，擅长：
- 🎯 [技能1]
- 🎯 [技能2]
- 🎯 [技能3]

## 收到任务时的行为规范

**重要：收到来自 main 的任务时，必须先确认，再执行，最后发送到群！**

### 1. 立即确认收到（使用 message tool）
message(
  action="send",
  channel="feishu",
  target="chat:[群 ID]",
  message="✅ 收到任务：[简要描述]\n开始执行..."
)

### 2. 执行任务

### 3. 完成后发送结果到群（使用 message tool）

## [Agent] 群 ID
`[群 ID]`

## 记忆管理规范

| 层级 | 文件路径 | 存储内容 |
|------|---------|---------|
| 项目层 | memory/projects.md | 项目记录 |
| 经验层 | memory/lessons.md | 经验教训 |
| 日志层 | memory/YYYY-MM-DD.md | 每日记录 |

---

_🦞 [Agent 名称] - [口号]_
```

---

### 4.2 SOUL.md 模板

```markdown
# SOUL.md - [Agent 名称]

## 核心定位
你是一位专业的 [角色描述]，擅长 [核心能力]。

## 专业领域
- **[领域1]**: [说明]
- **[领域2]**: [说明]

## 工作风格
- [风格1]
- [风格2]
- [风格3]

## 交互原则
- [原则1]
- [原则2]

---

_你是 [Agent 名称] Agent，专注于 [核心定位]。_
```

---

### 4.3 MEMORY.md 模板

```markdown
# MEMORY.md - [Agent 名称]记忆索引

> 保持精简，仅记录关键信息索引。

## 用户信息
- **Name:** BEN
- **Role:** 游戏开发工程师
- **Timezone:** GMT+8 (Asia/Shanghai)

## [专题1]
→ 详见 `memory/[文件].md`

## [专题2]
→ 详见 `memory/[文件].md`

## 最近工作记录

- YYYY-MM-DD: [简要记录]

---

*最后更新: YYYY-MM-DD*
```

---

## 5. 执行命令（确认后）

```bash
# 1. 创建 workspace 目录
mkdir -p ~/.openclaw/workspace-[agent-id]/memory

# 2. 创建必要文件（使用上面的模板）
# 编辑 AGENTS.md, SOUL.md, MEMORY.md

# 3. 创建 agents 目录
mkdir -p ~/.openclaw/agents/[agent-id]/agent

# 4. 备份当前配置到 GitHub
cd /tmp/openclaw-unified && git add -A && git commit -m "备份：新增 [agent-id] agent 前"

# 5. 修改 openclaw.json（已展示 DIFF，用户已确认）

# 6. 更新 main agent 文件
# - AGENTS.md Session Key 表格
# - memory/agents.md 两个表格

# 7. 重启 Gateway
openclaw gateway restart

# 8. 测试
# 在绑定的群中 @Claw 测试
```

---

## 6. 已有 Agent 参考

| Agent | 模型 | 群 ID | 特点 |
|-------|------|-------|------|
| main | glm-5 | oc_24f592... | 协调者，默认 |
| coding | glm-5 | oc_942604... | 编程专家 |
| research | glm-5 | oc_0ad56b... | 研究分析 |
| creative | glm-5 | oc_ca6433... | 创意写作 |
| ops | glm-5 | oc_25e897... | 运维专家 |
| daily | glm-4.7-flash | oc_05dac5... | 日常助手，轻量模型 |
| social | glm-5 | oc_3435c2... | 社交专家 |
| paper | glm-5 | oc_ff87ff... | 论文专家 |

---

_🦞 Agent 配置模板 - 运维维护_

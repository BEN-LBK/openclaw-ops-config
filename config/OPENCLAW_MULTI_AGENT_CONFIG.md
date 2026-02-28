# OpenClaw 多 Agent 配置文档

> 生成时间：2026-02-28 17:43 GMT+8
> 版本：2026.2.26

---

## 📋 概览

OpenClaw 多 Agent 系统采用**星型架构**，由主路由 Agent 协调 5 个专业 Agent 协作。

```
                    ┌─────────┐
                    │  main   │ ← 主路由（协调者）
                    │ 协调者  │
                    └────┬────┘
                         │
        ┌────────┬───────┼───────┬────────┐
        ▼        ▼       ▼       ▼        ▼
    ┌───────┐ ┌───────┐ ┌───────┐ ┌───────┐ ┌───────┐
    │coding │ │research│ │creative│ │  ops  │ │ daily │
    │编程   │ │ 研究   │ │ 创意   │ │ 运维  │ │ 日常  │
    └───────┘ └───────┘ └───────┘ └───────┘ └───────┘
```

---

## 🤖 Agent 配置

### 1. main - 主路由（协调者）

| 属性 | 值 |
|------|-----|
| **ID** | `main` |
| **名称** | 主路由（协调者） |
| **角色** | 默认 Agent，任务分发和协调 |
| **模型** | `zai/glm-5` |
| **工作空间** | `~/.openclaw/workspace` |
| **可调用的子 Agent** | coding, research, creative, ops, daily |
| **绑定群** | `oc_24f592cdcd889a0fedb948ab6ac95594` |

**职责：**
- 🎯 协调多个专业 Agent 协作
- 📋 分发任务到合适的子 Agent
- 📊 索引记录任务分配情况

**不直接执行具体任务**，而是分发到专业 Agent。

---

### 2. coding - 编程专家

| 属性 | 值 |
|------|-----|
| **ID** | `coding` |
| **名称** | 编程专家 |
| **模型** | `zai/glm-5` |
| **工作空间** | `~/.openclaw/workspace-coding` |
| **可调用的子 Agent** | main |
| **绑定群** | `oc_942604c408dcc5955b4b18eac7ac5a9c` |

**职责：**
- 代码编写和重构
- Bug 修复和调试
- 代码审查和优化
- 技术方案设计

---

### 3. research - 研究分析

| 属性 | 值 |
|------|-----|
| **ID** | `research` |
| **名称** | 研究分析 |
| **模型** | `zai/glm-5` |
| **工作空间** | `~/.openclaw/workspace-research` |
| **可调用的子 Agent** | main |
| **绑定群** | `oc_0ad56bc336f3b5a3a691d073f781acc8` |

**职责：**
- 网络搜索和信息收集
- 数据分析和报告
- 技术调研和对比
- 知识整理和归档

---

### 4. creative - 创意写作

| 属性 | 值 |
|------|-----|
| **ID** | `creative` |
| **名称** | 创意写作 |
| **模型** | `zai/glm-5` |
| **工作空间** | `~/.openclaw/workspace-creative` |
| **可调用的子 Agent** | main |
| **绑定群** | `oc_ca6433e1ababcdfb9a1dfd11d787efc7` |

**职责：**
- 文案创作和编辑
- 内容策划和构思
- 灵感收集和整理
- 风格优化和润色

---

### 5. ops - 运维专家

| 属性 | 值 |
|------|-----|
| **ID** | `ops` |
| **名称** | 运维专家 |
| **模型** | `zai/glm-5` |
| **工作空间** | `~/.openclaw/workspace-ops` |
| **可调用的子 Agent** | main |
| **绑定群** | `oc_25e8971cc716202703660ce51c390530` |

**职责：**
- 系统部署和维护
- 监控告警处理
- 故障排查和修复
- 配置管理和备份

---

### 6. daily - 日常助手

| 属性 | 值 |
|------|-----|
| **ID** | `daily` |
| **名称** | 日常助手 |
| **模型** | `zai/glm-4.7-flash` ⚡ (快速模型) |
| **工作空间** | `~/.openclaw/workspace-daily` |
| **可调用的子 Agent** | main |
| **绑定群** | `oc_05dac57d18e291948572a34458a05048` |

**职责：**
- 日常提醒和待办
- 简单问答和闲聊
- 个人偏好记忆
- 轻量级任务处理

---

## 🔗 Bindings 配置（群聊绑定）

| Agent | 群 ID | 说明 |
|-------|-------|------|
| main | `oc_24f592cdcd889a0fedb948ab6ac95594` | 主协调群 |
| coding | `oc_942604c408dcc5955b4b18eac7ac5a9c` | 编程群 |
| research | `oc_0ad56bc336f3b5a3a691d073f781acc8` | 研究群 |
| creative | `oc_ca6433e1ababcdfb9a1dfd11d787efc7` | 创意群 |
| ops | `oc_25e8971cc716202703660ce51c390530` | 运维群 |
| daily | `oc_05dac57d18e291948572a34458a05048` | 日常群 |

---

## 🔄 Subagents AllowAgents 配置

```json
{
  "main": {
    "allowAgents": ["coding", "research", "creative", "ops", "daily"]
  },
  "coding": {
    "allowAgents": ["main"]
  },
  "research": {
    "allowAgents": ["main"]
  },
  "creative": {
    "allowAgents": ["main"]
  },
  "ops": {
    "allowAgents": ["main"]
  },
  "daily": {
    "allowAgents": ["main"]
  }
}
```

**说明：**
- `main` 可以调用所有专业 Agent
- 专业 Agent 只能回调 `main`（用于通知结果）
- 形成星型拓扑，避免循环调用

---

## 📝 openclaw.json 配置（脱敏）

```json
{
  "meta": {
    "lastTouchedVersion": "2026.2.26",
    "lastTouchedAt": "2026-02-28T01:05:00.000Z"
  },
  "auth": {
    "profiles": {
      "zai:default": {
        "provider": "zai",
        "mode": "api_key"
      }
    }
  },
  "models": {
    "mode": "merge",
    "providers": {
      "zai": {
        "baseUrl": "https://open.bigmodel.cn/api/coding/paas/v4",
        "api": "openai-completions",
        "models": [
          {
            "id": "glm-5",
            "name": "GLM-5",
            "reasoning": true,
            "contextWindow": 204800,
            "maxTokens": 131072
          },
          {
            "id": "glm-4.7",
            "name": "GLM-4.7",
            "reasoning": true,
            "contextWindow": 204800,
            "maxTokens": 131072
          },
          {
            "id": "glm-4.7-flash",
            "name": "GLM-4.7 Flash",
            "reasoning": true,
            "contextWindow": 204800,
            "maxTokens": 131072
          },
          {
            "id": "glm-4.7-flashx",
            "name": "GLM-4.7 FlashX",
            "reasoning": true,
            "contextWindow": 204800,
            "maxTokens": 131072
          }
        ]
      }
    }
  },
  "agents": {
    "list": [
      {
        "id": "main",
        "name": "主路由（协调者）",
        "default": true,
        "workspace": "~/.openclaw/workspace",
        "model": "zai/glm-5",
        "subagents": {
          "allowAgents": ["coding", "research", "creative", "ops", "daily"]
        }
      },
      {
        "id": "coding",
        "name": "编程专家",
        "workspace": "~/.openclaw/workspace-coding",
        "model": "zai/glm-5",
        "subagents": {
          "allowAgents": ["main"]
        }
      },
      {
        "id": "research",
        "name": "研究分析",
        "workspace": "~/.openclaw/workspace-research",
        "model": "zai/glm-5",
        "subagents": {
          "allowAgents": ["main"]
        }
      },
      {
        "id": "creative",
        "name": "创意写作",
        "workspace": "~/.openclaw/workspace-creative",
        "model": "zai/glm-5",
        "subagents": {
          "allowAgents": ["main"]
        }
      },
      {
        "id": "ops",
        "name": "运维专家",
        "workspace": "~/.openclaw/workspace-ops",
        "model": "zai/glm-5",
        "subagents": {
          "allowAgents": ["main"]
        }
      },
      {
        "id": "daily",
        "name": "日常助手",
        "workspace": "~/.openclaw/workspace-daily",
        "model": "zai/glm-4.7-flash",
        "subagents": {
          "allowAgents": ["main"]
        }
      }
    ]
  },
  "channels": {
    "feishu": {
      "enabled": true,
      "connectionMode": "websocket",
      "dmPolicy": "pairing",
      "groupPolicy": "open",
      "accounts": {
        "default": {
          "appId": "cli_a906323e13f89ccb",
          "appSecret": "***REDACTED***",
          "botName": "Claw"
        }
      }
    }
  },
  "tools": {
    "agentToAgent": {
      "enabled": true,
      "allow": ["main", "coding", "research", "creative", "ops", "daily"]
    },
    "sessions": {
      "visibility": "all"
    }
  },
  "bindings": [
    {
      "agentId": "main",
      "match": {
        "channel": "feishu",
        "peer": { "kind": "group", "id": "oc_24f592cdcd889a0fedb948ab6ac95594" }
      }
    },
    {
      "agentId": "daily",
      "match": {
        "channel": "feishu",
        "peer": { "kind": "group", "id": "oc_05dac57d18e291948572a34458a05048" }
      }
    },
    {
      "agentId": "coding",
      "match": {
        "channel": "feishu",
        "peer": { "kind": "group", "id": "oc_942604c408dcc5955b4b18eac7ac5a9c" }
      }
    },
    {
      "agentId": "ops",
      "match": {
        "channel": "feishu",
        "peer": { "kind": "group", "id": "oc_25e8971cc716202703660ce51c390530" }
      }
    },
    {
      "agentId": "research",
      "match": {
        "channel": "feishu",
        "peer": { "kind": "group", "id": "oc_0ad56bc336f3b5a3a691d073f781acc8" }
      }
    },
    {
      "agentId": "creative",
      "match": {
        "channel": "feishu",
        "peer": { "kind": "group", "id": "oc_ca6433e1ababcdfb9a1dfd11d787efc7" }
      }
    }
  ]
}
```

---

## 📚 各 Agent AGENTS.md 概要

### main - 主路由

**核心定位：协调者，非执行者**

- 任务分发机制：使用 `sessions_send` 派发任务
- 记忆管理：只记录索引，不记录详情
- 模型分级：opus/sonnet/haiku 对应不同复杂度

### coding - 编程专家

**核心能力：代码即艺术**

- 记忆层级：项目层、技术层、经验层、日志层
- 可用 Skills：Claude Code CLI 集成
- 安全规范：敏感信息不提交 Git

### research - 研究分析

**核心能力：数据驱动决策**

- 记忆层级：课题层、数据层、经验层、日志层
- 可用工具：web_search, web_fetch, read
- 安全规范：注明信息来源，交叉验证

### creative - 创意写作

**核心能力：灵感无界**

- 记忆层级：项目层、素材层、经验层、日志层
- 安全规范：尊重版权，原创为主

### ops - 运维专家

**核心能力：稳定至上**

- 记忆层级：基础设施层、运维层、经验层、日志层
- 安全规范：危险操作必须确认，提供回滚方案
- 工作流程：评估→回滚方案→执行→验证→记录

### daily - 日常助手

**核心能力：让生活更轻松**

- 记忆层级：事务层、偏好层、经验层、日志层
- 能力边界：不涉及专业领域，转给对应 Agent
- 交互原则：像朋友交流，深夜勿扰

---

## 🏗️ 架构说明

### 星型拓扑优势

1. **单一入口**：所有请求通过 main 分发
2. **专业分工**：每个 Agent 专注自己的领域
3. **避免混乱**：专业 Agent 不直接互相调用
4. **易于扩展**：新增 Agent 只需连接 main

### 任务流转

```
用户请求 → main 群 → main Agent
                          ↓
                    识别任务类型
                          ↓
              sessions_send 派发
                          ↓
         ┌────────────────┼────────────────┐
         ↓                ↓                ↓
    coding 群        research 群       ops 群 ...
         ↓                ↓                ↓
    coding Agent     research Agent    ops Agent
         ↓                ↓                ↓
    在各自群回复详细结果
```

---

## 📌 相关链接

- **GitHub 仓库**：
  - https://github.com/BEN-LBK/openclaw-unified
  - https://github.com/BEN-LBK/openclaw-agents
- **OpenClaw 文档**：https://docs.openclaw.ai
- **ClawHub 技能市场**：https://clawhub.com

---

*🦞 OpenClaw Multi-Agent System - 协作无界*

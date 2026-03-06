# 基础设施配置速查

> 服务器、API、部署等配置信息的快速参考

---

## 搜索服务

**优先级规则：**
1. 智谱联网搜索 (zai-search) - 优先使用，中文优化
2. Tavily 搜索 - 回退方案，国际搜索

**使用方式：**
```bash
# 智谱搜索 (优先)
mcporter call zai-search.webSearchPrime search_query="搜索内容"

# Tavily 搜索 (回退)
python3 ~/workspace/skills/tavily/scripts/tavily_search.py "搜索内容"
```

**配置位置：**
- 智谱 MCP: `~/.mcporter/mcporter.json`
- Tavily Skill: `~/workspace/skills/tavily/`

---

## 智谱 Coding Plan MCP 服务

| MCP | 功能 | 主要工具 |
|-----|------|----------|
| **zai-search** | 联网搜索 | `webSearchPrime` |
| **zai-reader** | 网页读取 | `webReader` (URL → Markdown/Text) |
| **zai-zread** | GitHub 文档搜索 | `search_doc`, `read_file` |
| **zai-vision** | 视觉理解 | `ui_to_artifact`, `extract_text_from_screenshot`, `diagnose_error_screenshot` |

**使用示例：**
```bash
# 网页搜索
mcporter call zai-search.webSearchPrime search_query="搜索内容"

# 读取网页
mcporter call zai-reader.webReader url="https://example.com"

# 搜索 GitHub 仓库文档
mcporter call zai-zread.search_doc repo_name="owner/repo" query="搜索关键词"

# 截图提取文字
mcporter call zai-vision.extract_text_from_screenshot image_source="图片路径" prompt="提取文字"
```

---

## API Keys
- **智谱 API:** `a9d0c153ebf247eaac6c8c0f8457d6c7.YzF68GIp0aKI7bvZ` (Coding Plan)
- **Tavily API:** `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`
- **SiliconFlow:** 已配置 (用于 memorySearch embedding)

## 服务器
*暂无记录*

## 常用命令
*暂无记录*

---

*最后更新: 2026-02-28*

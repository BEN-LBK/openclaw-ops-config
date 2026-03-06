#!/bin/bash
# memory-maintenance.sh - 每日记忆维护脚本
# 用途：遍历所有 agent workspace，压缩和清理记忆文件

set -e

LOG_FILE="$HOME/.openclaw/workspace-ops/memory/maintenance-$(date +%Y-%m-%d).log"
TODAY=$(date +%Y-%m-%d)
THREE_DAYS_AGO=$(date -v-3d +%Y-%m-%d 2>/dev/null || date -d "3 days ago" +%Y-%m-%d)
SEVEN_DAYS_AGO=$(date -v-7d +%Y-%m-%d 2>/dev/null || date -d "7 days ago" +%Y-%m-%d)

log() {
    echo "[$(date '+%H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log "===== 开始记忆维护 ====="

# 遍历所有 agent workspace
for workspace in "$HOME/.openclaw/workspace-"*; do
    agent_name=$(basename "$workspace" | sed 's/workspace-//')
    memory_dir="$workspace/memory"
    
    if [ ! -d "$memory_dir" ]; then
        continue
    fi
    
    log "处理: $agent_name"
    
    # 1. 压缩 3 天前的每日日志
    for daily_log in "$memory_dir"/2*.md; do
        if [ ! -f "$daily_log" ]; then
            continue
        fi
        
        log_date=$(basename "$daily_log" .md)
        
        # 跳过今天和最近 3 天
        if [[ "$log_date" > "$THREE_DAYS_AGO" ]] || [[ "$log_date" == "$TODAY" ]]; then
            continue
        fi
        
        # 压缩内容（保留标题，移除空行和重复内容）
        lines=$(wc -l < "$daily_log")
        if [ "$lines" -gt 50 ]; then
            log "  压缩: $(basename $daily_log) ($lines 行)"
            # 保留前 20 行（通常是重要摘要）
            head -20 "$daily_log" > "$daily_log.tmp"
            echo "" >> "$daily_log.tmp"
            echo "_已压缩，原文 $lines 行_" >> "$daily_log.tmp"
            mv "$daily_log.tmp" "$daily_log"
        fi
    done
    
    # 2. 删除 7 天前的每日日志
    for old_log in "$memory_dir"/2*.md; do
        if [ ! -f "$old_log" ]; then
            continue
        fi
        
        log_date=$(basename "$old_log" .md)
        
        if [[ "$log_date" < "$SEVEN_DAYS_AGO" ]]; then
            log "  删除过期: $(basename $old_log)"
            rm "$old_log"
        fi
    done
    
    # 3. 统计
    total_lines=$(wc -l "$memory_dir"/*.md 2>/dev/null | tail -1 | awk '{print $1}')
    total_size=$(du -sh "$memory_dir" | cut -f1)
    log "  结果: $total_size ($total_lines 行)"
done

log "===== 维护完成 ====="
log ""

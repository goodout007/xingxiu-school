#!/bin/bash

# 通义万相创意海报生成脚本
# 文档：https://help.aliyun.com/zh/model-studio/creative-poster-generation-overview

API_KEY="sk-4a381070302c49728393b142e7baf0af"
API_URL="https://dashscope.aliyuncs.com/api/v1/services/aigc/text2image/image-synthesis"

# 默认参数
TITLE="${1:-星秀职业培训学校}"
SUB_TITLE="${2:-AI 赋能美业教育}"
BODY_TEXT="${3:-学真技术、拿正规证书、享就业扶持、圆创业梦想}"
PROMPT_ZH="${4:-美业学校，现代化教室，专业设备，温馨环境}"
WH_RATIO="${5:-竖版}"
LORA_NAME="${6:-童话油画}"
OUTPUT_DIR="./poster_output"

# 创建输出目录
mkdir -p "$OUTPUT_DIR"

echo "🎨 开始生成创意海报..."
echo "📝 标题：$TITLE"
echo "📝 副标题：$SUB_TITLE"
echo "🎨 风格：$LORA_NAME"
echo "📐 版式：$WH_RATIO"
echo ""

# 步骤 1：创建任务
echo "⏳ 步骤 1/2：创建海报生成任务..."

RESPONSE=$(curl -s --location --request POST "$API_URL" \
  --header 'X-DashScope-Async: enable' \
  --header 'Content-Type: application/json' \
  --header "Authorization: Bearer $API_KEY" \
  --data-raw "{
    \"model\": \"wanx-poster-generation-v1\",
    \"input\": {
      \"title\": \"$TITLE\",
      \"sub_title\": \"$SUB_TITLE\",
      \"body_text\": \"$BODY_TEXT\",
      \"prompt_text_zh\": \"$PROMPT_ZH\",
      \"wh_ratios\": \"$WH_RATIO\",
      \"lora_name\": \"$LORA_NAME\",
      \"lora_weight\": 0.8,
      \"ctrl_ratio\": 0.7,
      \"ctrl_step\": 0.7,
      \"generate_mode\": \"generate\",
      \"generate_num\": 1
    },
    \"parameters\": {}
  }")

echo "📥 创建任务响应："
echo "$RESPONSE" | jq '.' 2>/dev/null || echo "$RESPONSE"

# 提取 task_id
TASK_ID=$(echo "$RESPONSE" | jq -r '.output.task_id' 2>/dev/null)

if [ -z "$TASK_ID" ] || [ "$TASK_ID" == "null" ]; then
    echo "❌ 任务创建失败！"
    echo "错误信息：$RESPONSE"
    exit 1
fi

echo "✅ 任务创建成功！Task ID: $TASK_ID"
echo ""

# 步骤 2：轮询查询任务状态
echo "⏳ 步骤 2/2：等待海报生成完成..."
MAX_RETRIES=30
RETRY_COUNT=0

while [ $RETRY_COUNT -lt $MAX_RETRIES ]; do
    sleep 3
    
    TASK_RESPONSE=$(curl -s --location --request GET "https://dashscope.aliyuncs.com/api/v1/tasks/$TASK_ID" \
      --header "Authorization: Bearer $API_KEY")
    
    TASK_STATUS=$(echo "$TASK_RESPONSE" | jq -r '.output.task_status' 2>/dev/null)
    
    echo "📊 当前状态：$TASK_STATUS (尝试 $((RETRY_COUNT + 1))/$MAX_RETRIES)"
    
    if [ "$TASK_STATUS" == "SUCCEEDED" ]; then
        echo ""
        echo "🎉 海报生成成功！"
        echo ""
        
        # 提取结果
        RENDER_URL=$(echo "$TASK_RESPONSE" | jq -r '.output.render_urls[0]' 2>/dev/null)
        BG_URL=$(echo "$TASK_RESPONSE" | jq -r '.output.bg_urls[0]' 2>/dev/null)
        AUX_PARAMS=$(echo "$TASK_RESPONSE" | jq -r '.output.auxiliary_parameters[0]' 2>/dev/null)
        
        echo "🖼️  海报 URL: $RENDER_URL"
        echo "🖼️  背景 URL: $BG_URL"
        echo ""
        
        # 下载海报图片
        TIMESTAMP=$(date +%Y%m%d_%H%M%S)
        POSTER_FILE="$OUTPUT_DIR/poster_${TIMESTAMP}.jpg"
        BG_FILE="$OUTPUT_DIR/bg_${TIMESTAMP}.jpg"
        
        echo "⬇️  正在下载海报图片..."
        curl -s -o "$POSTER_FILE" "$RENDER_URL"
        curl -s -o "$BG_FILE" "$BG_URL"
        
        echo ""
        echo "✅ 下载完成！"
        echo "📁 海报文件：$POSTER_FILE"
        echo "📁 背景文件：$BG_FILE"
        echo ""
        
        # 保存任务信息
        echo "$TASK_RESPONSE" | jq '.' > "$OUTPUT_DIR/task_${TIMESTAMP}.json"
        
        # 输出 HTML 代码
        echo "📋 HTML 代码（可直接插入网页）："
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        cat << EOF
<div class="image-card" style="margin: 20px 0;">
    <img src="$RENDER_URL" alt="$TITLE 海报">
    <div class="caption">🎨 $TITLE - $LORA_NAME 风格</div>
</div>
EOF
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        
        exit 0
        
    elif [ "$TASK_STATUS" == "FAILED" ]; then
        echo ""
        echo "❌ 海报生成失败！"
        echo "错误信息：$TASK_RESPONSE"
        exit 1
    elif [ "$TASK_STATUS" == "PENDING" ] || [ "$TASK_STATUS" == "RUNNING" ]; then
        # 继续等待
        :
    else
        echo "⚠️  未知状态：$TASK_STATUS"
    fi
    
    RETRY_COUNT=$((RETRY_COUNT + 1))
done

echo ""
echo "❌ 等待超时！任务可能仍在处理中。"
echo "你可以稍后使用以下命令查询任务状态："
echo "curl -H \"Authorization: Bearer $API_KEY\" https://dashscope.aliyuncs.com/api/v1/tasks/$TASK_ID"

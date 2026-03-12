#!/bin/bash

# 生成学校简介背景图
cd /home/haha/.openclaw/workspace/aimeiye

API_KEY="sk-4a381070302c49728393b142e7baf0af"
API_URL="https://dashscope.aliyuncs.com/api/v1/services/aigc/text2image/image-synthesis"

echo "🎨 生成学校简介背景图（带操场、学生）..."

RESPONSE=$(curl -s --location --request POST "$API_URL" \
  --header 'X-DashScope-Async: enable' \
  --header 'Content-Type: application/json' \
  --header "Authorization: Bearer $API_KEY" \
  --data-raw "{
    \"model\": \"wanx-poster-generation-v1\",
    \"input\": {
      \"title\": \"星秀职业培训学校\",
      \"sub_title\": \"培养美业精英人才\",
      \"body_text\": \"雄厚的师资，专业的教学，优雅的环境\",
      \"prompt_text_zh\": \"现代化职业学校，宽阔的操场，学生们在操场上活动，教学楼，蓝天白云，阳光明媚，青春活力，教育氛围\",
      \"wh_ratios\": \"横版\",
      \"lora_name\": \"真实场景\",
      \"lora_weight\": 0.8,
      \"ctrl_ratio\": 0.7,
      \"ctrl_step\": 0.7,
      \"generate_mode\": \"generate\",
      \"generate_num\": 1
    },
    \"parameters\": {}
  }")

echo "$RESPONSE" | jq '.'

TASK_ID=$(echo "$RESPONSE" | jq -r '.output.task_id')

if [ -z "$TASK_ID" ] || [ "$TASK_ID" == "null" ]; then
    echo "❌ 任务创建失败"
    exit 1
fi

echo "✅ Task ID: $TASK_ID"
echo "⏳ 等待生成完成..."

for i in {1..30}; do
    sleep 3
    TASK_RESP=$(curl -s --location --request GET "https://dashscope.aliyuncs.com/api/v1/tasks/$TASK_ID" \
      --header "Authorization: Bearer $API_KEY")
    
    STATUS=$(echo "$TASK_RESP" | jq -r '.output.task_status')
    echo "📊 状态：$STATUS ($i/30)"
    
    if [ "$STATUS" == "SUCCEEDED" ]; then
        RENDER_URL=$(echo "$TASK_RESP" | jq -r '.output.render_urls[0]')
        echo "✅ 生成成功！"
        echo "🖼️ URL: $RENDER_URL"
        
        mkdir -p ./images
        curl -s -o "./images/school_intro_bg.jpg" "$RENDER_URL"
        echo "✅ 已保存到 ./images/school_intro_bg.jpg"
        exit 0
    elif [ "$STATUS" == "FAILED" ]; then
        echo "❌ 生成失败：$TASK_RESP"
        exit 1
    fi
done

echo "❌ 超时"

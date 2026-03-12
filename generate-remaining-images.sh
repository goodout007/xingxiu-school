#!/bin/bash

# 生成剩余 AI 美业系统图片
cd /home/haha/.openclaw/workspace/aimeiye

API_KEY="sk-4a381070302c49728393b142e7baf0af"
API_URL="https://dashscope.aliyuncs.com/api/v1/services/aigc/text2image/image-synthesis"

generate_image() {
    local filename=$1
    local prompt=$2
    
    echo "🎨 生成：$filename"
    
    RESPONSE=$(curl -s --location --request POST "$API_URL" \
      --header 'X-DashScope-Async: enable' \
      --header 'Content-Type: application/json' \
      --header "Authorization: Bearer $API_KEY" \
      --data-raw "{
        \"model\": \"wanx-poster-generation-v1\",
        \"input\": {
          \"title\": \"AI 美业系统\",
          \"sub_title\": \"科技赋能美业\",
          \"body_text\": \"智能化教学\",
          \"prompt_text_zh\": \"$prompt\",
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
    
    TASK_ID=$(echo "$RESPONSE" | jq -r '.output.task_id')
    [ -z "$TASK_ID" ] || [ "$TASK_ID" == "null" ] && { echo "❌ 失败"; return 1; }
    
    echo "⏳ Task: $TASK_ID"
    
    for i in {1..40}; do
        sleep 4
        STATUS=$(curl -s "https://dashscope.aliyuncs.com/api/v1/tasks/$TASK_ID" \
          -H "Authorization: Bearer $API_KEY" | jq -r '.output.task_status')
        
        if [ "$STATUS" == "SUCCEEDED" ]; then
            URL=$(curl -s "https://dashscope.aliyuncs.com/api/v1/tasks/$TASK_ID" \
              -H "Authorization: Bearer $API_KEY" | jq -r '.output.render_urls[0]')
            curl -s -o "./images/${filename}.jpg" "$URL"
            echo "✅ 成功：${filename}.jpg"
            return 0
        elif [ "$STATUS" == "FAILED" ]; then
            echo "❌ 失败"
            return 1
        fi
        echo "  状态：$STATUS ($i/40)"
    done
    return 1
}

# 生成剩余图片
generate_image "ai_makeup" "智能化妆镜，AR 虚拟试妆，女性对镜试妆，科技感，美容院，紫色调"
generate_image "ai_hair_design" "AI 发型设计，电脑屏幕显示发型方案，发型师工作，现代沙龙，专业设备"
generate_image "ai_skin_test" "皮肤检测仪，AI 面部分析，美容师操作设备，高科技，白色调，美容院"

echo ""
echo "📁 生成结果："
ls -la ./images/*.jpg

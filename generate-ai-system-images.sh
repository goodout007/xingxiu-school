#!/bin/bash

# 生成 AI 美业系统展示图片
cd /home/haha/.openclaw/workspace/aimeiye

API_KEY="sk-4a381070302c49728393b142e7baf0af"
API_URL="https://dashscope.aliyuncs.com/api/v1/services/aigc/text2image/image-synthesis"

mkdir -p ./images

# 定义要生成的图片
declare -a IMAGES=(
    "ai_haircut:AI 智能剪发实训系统，VR 虚拟现实剪发训练，学员戴 VR 头显练习剪发，科技感，现代化美业教室，专业设备，蓝色调，未来感，高清写实:真实场景"
    "ai_makeup:AI 虚拟试妆系统，智能化妆镜，AR 试妆技术，女性对着智能镜子试妆，数字化美妆，科技感，紫色调，高端美容院:真实场景"
    "ai_hair_design:AI 发型设计系统，电脑屏幕显示 AI 发型设计方案，发型师使用 AI 工具为客户设计发型，智能化美业，现代沙龙，专业设备:真实场景"
    "ai_skin_test:AI 皮肤检测系统，高科技皮肤检测仪，AI 面部分析，专业美容师操作皮肤检测设备，数字化护肤，科技感，白色调，高端美容院:真实场景"
)

for IMG_DATA in "${IMAGES[@]}"; do
    IFS=':' read -r FILENAME PROMPT STYLE <<< "$IMG_DATA"
    
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "🎨 生成：$FILENAME"
    echo "📝 提示词：$PROMPT"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    RESPONSE=$(curl -s --location --request POST "$API_URL" \
      --header 'X-DashScope-Async: enable' \
      --header 'Content-Type: application/json' \
      --header "Authorization: Bearer $API_KEY" \
      --data-raw "{
        \"model\": \"wanx-poster-generation-v1\",
        \"input\": {
          \"title\": \"AI 美业系统\",
          \"sub_title\": \"科技赋能美业教育\",
          \"body_text\": \"智能化教学，专业化培养\",
          \"prompt_text_zh\": \"$PROMPT\",
          \"wh_ratios\": \"横版\",
          \"lora_name\": \"$STYLE\",
          \"lora_weight\": 0.8,
          \"ctrl_ratio\": 0.7,
          \"ctrl_step\": 0.7,
          \"generate_mode\": \"generate\",
          \"generate_num\": 1
        },
        \"parameters\": {}
      }")
    
    echo "$RESPONSE" | jq '.' 2>/dev/null
    
    TASK_ID=$(echo "$RESPONSE" | jq -r '.output.task_id')
    
    if [ -z "$TASK_ID" ] || [ "$TASK_ID" == "null" ]; then
        echo "❌ 任务创建失败"
        continue
    fi
    
    echo "✅ Task ID: $TASK_ID"
    echo "⏳ 等待生成..."
    
    for i in {1..30}; do
        sleep 3
        TASK_RESP=$(curl -s --location --request GET "https://dashscope.aliyuncs.com/api/v1/tasks/$TASK_ID" \
          --header "Authorization: Bearer $API_KEY")
        
        STATUS=$(echo "$TASK_RESP" | jq -r '.output.task_status')
        
        if [ "$STATUS" == "SUCCEEDED" ]; then
            RENDER_URL=$(echo "$TASK_RESP" | jq -r '.output.render_urls[0]')
            echo "✅ 生成成功！"
            echo "🖼️ $RENDER_URL"
            
            curl -s -o "./images/${FILENAME}.jpg" "$RENDER_URL"
            echo "✅ 已保存：./images/${FILENAME}.jpg"
            break
        elif [ "$STATUS" == "FAILED" ]; then
            echo "❌ 生成失败"
            break
        else
            echo "📊 状态：$STATUS ($i/30)"
        fi
    done
    
    echo ""
    sleep 2
done

echo ""
echo "🎉 所有 AI 美业系统图片生成完成！"
ls -la ./images/*.jpg

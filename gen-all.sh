#!/bin/bash

# 快速生成 AI 美业系统图片
cd /home/haha/.openclaw/workspace/aimeiye

API_KEY="sk-4a381070302c49728393b142e7baf0af"
API_URL="https://dashscope.aliyuncs.com/api/v1/services/aigc/text2image/image-synthesis"

mkdir -p ./images

gen() {
    local name=$1 prompt=$2
    echo "🎨 $name..."
    
    local resp=$(curl -s -X POST "$API_URL" \
      -H 'X-DashScope-Async: enable' -H 'Content-Type: application/json' \
      -H "Authorization: Bearer $API_KEY" \
      -d "{\"model\":\"wanx-poster-generation-v1\",\"input\":{\"title\":\"AI 美业\",\"sub_title\":\"智能系统\",\"body_text\":\"科技赋能\",\"prompt_text_zh\":\"$prompt\",\"wh_ratios\":\"横版\",\"lora_name\":\"真实场景\",\"generate_mode\":\"generate\"},\"parameters\":{}}")
    
    local tid=$(echo "$resp" | jq -r '.output.task_id')
    [ "$tid" == "null" ] && { echo "❌"; return 1; }
    
    for i in {1..25}; do
        sleep 5
        local st=$(curl -s "https://dashscope.aliyuncs.com/api/v1/tasks/$tid" -H "Authorization: Bearer $API_KEY" | jq -r '.output.task_status')
        [ "$st" == "SUCCEEDED" ] && {
            local url=$(curl -s "https://dashscope.aliyuncs.com/api/v1/tasks/$tid" -H "Authorization: Bearer $API_KEY" | jq -r '.output.render_urls[0]')
            curl -s -o "./images/${name}.jpg" "$url" && echo "✅ ${name}.jpg" && return 0
        }
        [ "$st" == "FAILED" ] && { echo "❌"; return 1; }
        echo -n "."
    done
    echo "⏰"
    return 1
}

# 生成 4 张 AI 系统图片
gen "ai_makeup" "智能化妆镜，AR 虚拟试妆，女性对镜试妆，科技感，紫色调，高端美容院"
gen "ai_hair_design" "AI 发型设计，电脑屏幕显示发型方案，发型师工作，现代沙龙，专业设备"
gen "ai_skin_test" "皮肤检测仪，AI 面部分析，美容师操作设备，高科技，白色调，美容院"

# 生成门店体系图片
gen "store_tech" "现代科技风美发沙龙，白色灰色主色调，蓝色 LED 灯带，科技感，透明玻璃，开放式空间"
gen "store_nordic" "温馨北欧风美发店，原木色米白色，绿植装饰，温馨舒适，专业可靠"
gen "store_luxury" "轻奢 ins 风美容院，粉色金色，大理石黄铜元素，精致高颜值，网红打卡墙"
gen "franchise_std" "标准加盟店门头，统一 VI 标准，紫色白色品牌色，简洁专业，品牌标识"
gen "franchise_flag" "旗舰店门头，高端大气，AI 体验区，作品展示区，休息区，品质服务"
gen "franchise_comm" "社区店门头，温馨亲民，暖色调，邻里友好，小型门头，服务价目表"
gen "partner_store" "合作门店，实习基地，人才输送，技术合作，专业美发店，现代装修"

echo ""
echo "📁 生成结果:"
ls -lh ./images/*.jpg 2>/dev/null

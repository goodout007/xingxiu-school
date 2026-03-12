#!/bin/bash

# 重新生成门店体系图片 - 带星秀品牌元素
cd /home/haha/.openclaw/workspace/aimeiye

API_KEY="sk-4a381070302c49728393b142e7baf0af"
API_URL="https://dashscope.aliyuncs.com/api/v1/services/aigc/text2image/image-synthesis"

mkdir -p ./images

gen() {
    local name=$1 prompt=$2
    
    echo "🎨 生成：$name"
    
    # 创建任务
    local resp=$(curl -s -X POST "$API_URL" \
      -H 'X-DashScope-Async: enable' -H 'Content-Type: application/json' \
      -H "Authorization: Bearer $API_KEY" \
      -d "{\"model\":\"wanx-poster-generation-v1\",\"input\":{\"title\":\"星秀美业\",\"sub_title\":\"专业连锁\",\"body_text\":\"\",\"prompt_text_zh\":\"$prompt\",\"wh_ratios\":\"横版\",\"lora_name\":\"真实场景\",\"generate_mode\":\"generate\"},\"parameters\":{}}")
    
    local tid=$(echo "$resp" | jq -r '.output.task_id')
    if [ "$tid" == "null" ] || [ -z "$tid" ]; then
        echo "❌ 任务创建失败"
        return 1
    fi
    
    echo "⏳ Task: $tid"
    
    # 轮询状态
    for i in {1..30}; do
        sleep 5
        local task_resp=$(curl -s "https://dashscope.aliyuncs.com/api/v1/tasks/$tid" -H "Authorization: Bearer $API_KEY")
        local st=$(echo "$task_resp" | jq -r '.output.task_status')
        
        if [ "$st" == "SUCCEEDED" ]; then
            local url=$(echo "$task_resp" | jq -r '.output.render_urls[0]')
            echo "✅ 成功，下载中..."
            curl -sL -o "./images/${name}.jpg" "$url"
            if [ -f "./images/${name}.jpg" ] && [ -s "./images/${name}.jpg" ]; then
                echo "✅ ${name}.jpg ($(ls -lh "./images/${name}.jpg" | awk '{print $5}'))"
                return 0
            else
                echo "⚠️ 下载失败"
                return 1
            fi
        elif [ "$st" == "FAILED" ]; then
            echo "❌ 生成失败"
            return 1
        fi
        echo "  → $st ($i/30)"
    done
    
    echo "⏰ 超时"
    return 1
}

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🏪 自营店系列（3 张）"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
gen "store_tech_v2" "星秀美发沙龙门头，紫色白色品牌色，现代科技感，蓝色 LED 灯带，透明玻璃门窗，接待台和美发椅，专业美发店，高端大气"
gen "store_nordic_v2" "星秀美发店门头，北欧温馨风格，原木色米白色，落地玻璃窗，绿植装饰，温馨舒适，专业可靠"
gen "store_luxury_v2" "星秀美容沙龙门头，轻奢 ins 风，粉色金色，大理石黄铜元素，网红打卡墙，精致高颜值"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔗 加盟店系列（3 张）"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
gen "franchise_std_v2" "星秀标准加盟店，统一 VI 设计，紫色白色品牌色，简洁专业，品牌 LOGO 醒目，60-100 平米"
gen "franchise_flag_v2" "星秀旗舰店，高端大气，紫色品牌色，大型品牌墙，AI 体验区，作品展示，100-200 平米"
gen "franchise_comm_v2" "星秀社区店，温馨亲民，暖色调，40-60 平米，邻里友好，服务价目表，居民区"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🤝 合作店（1 张）"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
gen "partner_store_v2" "星秀合作门店，专业美发店，现代装修，实习基地，人才输送，技术合作，商业区"

echo ""
echo "📁 生成结果:"
ls -lh ./images/*_v2.jpg 2>/dev/null || echo "暂无文件"

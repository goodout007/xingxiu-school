#!/bin/bash

# 重新生成门店体系图片 - 带星秀品牌元素
cd /home/haha/.openclaw/workspace/aimeiye

API_KEY="sk-4a381070302c49728393b142e7baf0af"
API_URL="https://dashscope.aliyuncs.com/api/v1/services/aigc/text2image/image-synthesis"

mkdir -p ./images

gen() {
    local name=$1 prompt=$2
    echo "🎨 生成：$name"
    
    local resp=$(curl -s -X POST "$API_URL" \
      -H 'X-DashScope-Async: enable' -H 'Content-Type: application/json' \
      -H "Authorization: Bearer $API_KEY" \
      -d "{\"model\":\"wanx-poster-generation-v1\",\"input\":{\"title\":\"星秀美业\",\"sub_title\":\"专业连锁\",\"body_text\":\"\",\"prompt_text_zh\":\"$prompt\",\"wh_ratios\":\"横版\",\"lora_name\":\"真实场景\",\"generate_mode\":\"generate\"},\"parameters\":{}}")
    
    local tid=$(echo "$resp" | jq -r '.output.task_id')
    [ "$tid" == "null" ] && { echo "❌ 失败"; return 1; }
    
    echo "⏳ Task: $tid"
    for i in {1..30}; do
        sleep 5
        local st=$(curl -s "https://dashscope.aliyuncs.com/api/v1/tasks/$tid" -H "Authorization: Bearer $API_KEY" | jq -r '.output.task_status')
        if [ "$st" == "SUCCEEDED" ]; then
            local url=$(curl -s "https://dashscope.aliyuncs.com/api/v1/tasks/$tid" -H "Authorization: Bearer $API_KEY" | jq -r '.output.render_urls[0]')
            curl -s -o "./images/${name}.jpg" "$URL"
            echo "✅ ${name}.jpg"
            return 0
        elif [ "$st" == "FAILED" ]; then
            echo "❌ 失败"
            return 1
        fi
        echo "  $st ($i/30)"
    done
    return 1
}

# 自营店 - 根据参考图片风格生成
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🏪 自营店系列（3 张）"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

gen "store_tech_new" "星秀美发沙龙门头，紫色白色品牌色，现代科技感，蓝色 LED 灯带装饰，透明玻璃门窗，店内可见接待台和美发椅，专业美发店，高端大气，商业街区"

gen "store_nordic_new" "星秀美发店门头，北欧温馨风格，原木色搭配米白色，大型落地玻璃窗，店内绿植装饰，温馨舒适，专业可靠，社区商业街"

gen "store_luxury_new" "星秀美容沙龙门头，轻奢 ins 风格，粉色金色装饰，大理石台面，黄铜元素点缀，网红打卡墙，精致高颜值，适合拍照，高端商圈"

# 加盟店系列
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔗 加盟店系列（3 张）"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

gen "franchise_std_new" "星秀标准加盟店门头，统一 VI 设计，紫色白色品牌主色，简洁专业，品牌 LOGO 标识醒目，中型门店，60-100 平米，大众化商业区"

gen "franchise_flag_new" "星秀旗舰店门头，高端大气，紫色品牌色，大型品牌展示墙，AI 体验区，作品展示区，客户休息区，100-200 平米，高端商圈"

gen "franchise_comm_new" "星秀社区加盟店门头，温馨亲民，暖色调，小型门店 40-60 平米，邻里友好氛围，服务价目表展示，居民区商业街"

# 合作店
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🤝 合作店（1 张）"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

gen "partner_store_new" "星秀合作门店，专业美发店，现代装修风格，实习基地标识，人才输送合作，技术合作，中型规模，商业区"

echo ""
echo "📁 生成完成！新图片:"
ls -lh ./images/*_new.jpg 2>/dev/null

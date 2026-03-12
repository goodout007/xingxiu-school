#!/bin/bash

# 批量生成不同风格的海报
cd /home/haha/.openclaw/workspace/aimeiye

echo "🎨 开始批量生成海报..."
echo ""

# 定义风格数组
declare -a STYLES=(
    "2D 插画 1"
    "浩瀚星云"
    "光线粒子"
    "中国水墨"
    "真实场景"
    "2D 卡通"
)

# 为每个风格生成海报
for STYLE in "${STYLES[@]}"; do
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "🎨 生成风格：$STYLE"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    ./generate-poster.sh \
        "星秀职业培训学校" \
        "AI 赋能美业教育" \
        "学真技术、拿正规证书、享就业扶持、圆创业梦想" \
        "美业学校，现代化教室，专业设备，温馨环境" \
        "竖版" \
        "$STYLE"
    
    echo ""
    sleep 2
done

echo ""
echo "🎉 所有海报生成完成！"
echo "📁 输出目录：./poster_output/"
ls -la ./poster_output/*.jpg 2>/dev/null

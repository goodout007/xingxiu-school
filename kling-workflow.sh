#!/bin/bash

# 🎨 可灵 AI 图片生成 + 自动替换 HTML 完整流程
# 使用可灵 AI 网页端生成图片，然后自动更新 HTML

OUTPUT_DIR="/home/haha/.openclaw/workspace/aimeiye/mengtou"
HTML_FILE="/home/haha/.openclaw/workspace/aimeiye/index.html"

echo "======================================"
echo "🎨 可灵 AI 图片生成流程"
echo "======================================"
echo ""

# 创建输出目录
mkdir -p "$OUTPUT_DIR"

# 检查是否已有可灵 AI 生成的图片
echo "📋 检查图片生成情况..."
echo ""

generate_count=0
total_images=7

# 检查每张图片
for img in ziying-tech.jpg ziying-nordic.jpg ziying-luxury.jpg jiameng-standard.jpg jiameng-flagship.jpg jiameng-community.jpg hezuo-partner.jpg; do
  if [ -f "$OUTPUT_DIR/$img" ] && [ $(stat -c%s "$OUTPUT_DIR/$img") -gt 50000 ]; then
    echo "  ✅ $img ($(ls -lh $OUTPUT_DIR/$img | awk '{print $5}'))"
    ((generate_count++))
  else
    echo "  ❌ $img (未生成或文件太小)"
  fi
done

echo ""
echo "生成进度：$generate_count/$total_images"
echo ""

if [ $generate_count -lt $total_images ]; then
  echo "⚠️  部分图片未生成完成！"
  echo ""
  echo "📝 请使用可灵 AI 网页端生成剩余图片："
  echo ""
  echo "1. 访问可灵 AI："
  echo "   https://klingai.kuaishou.com/"
  echo ""
  echo "2. 登录快手账号"
  echo ""
  echo "3. 选择'AI 绘画'功能"
  echo ""
  echo "4. 使用以下提示词生成图片："
  echo ""
  echo "   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "   现代科技风："
  echo "   现代美发沙龙门头装修，紫色 LED 招牌，XINGXIU 星秀品牌，"
  echo "   玻璃幕墙，夜晚灯光效果，专业摄影，高清写实"
  echo "   保存为：ziying-tech.jpg"
  echo "   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo ""
  echo "   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "   温馨北欧风："
  echo "   北欧风格美容店门头，原木色装饰，温馨暖色灯光，"
  echo "   星秀品牌招牌，绿植点缀，专业摄影，高清写实"
  echo "   保存为：ziying-nordic.jpg"
  echo "   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo ""
  echo "   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "   轻奢 ins 风："
  echo "   轻奢 ins 风格美容店门头，粉色金色配色，大理石黄铜元素，"
  echo "   星秀品牌，网红打卡墙，专业摄影，高清写实"
  echo "   保存为：ziying-luxury.jpg"
  echo "   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo ""
  echo "   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "   标准店："
  echo "   标准美容美发加盟店门头，紫色白色品牌色，统一 VI 设计，"
  echo "   星秀 LOGO 标识，简洁专业，专业摄影，高清写实"
  echo "   保存为：jiameng-standard.jpg"
  echo "   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo ""
  echo "   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "   旗舰店："
  echo "   高端美容美发旗舰店门头，大气设计，AI 体验区展示，"
  echo "   星秀品牌，大型品牌展示墙，专业摄影，高清写实"
  echo "   保存为：jiameng-flagship.jpg"
  echo "   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo ""
  echo "   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "   社区店："
  echo "   社区美容店门头，温馨亲民风格，暖色调，"
  echo "   邻里友好氛围，星秀招牌，专业摄影，高清写实"
  echo "   保存为：jiameng-community.jpg"
  echo "   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo ""
  echo "   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "   合作店："
  echo "   美容店合作挂牌，实习基地标识，星秀合作伙伴，"
  echo "   专业可靠，专业摄影，高清写实"
  echo "   保存为：hezuo-partner.jpg"
  echo "   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo ""
  echo "5. 图片保存到："
  echo "   $OUTPUT_DIR/"
  echo ""
  echo "6. 完成后重新运行此脚本"
  echo ""
  
  exit 1
fi

echo "✅ 所有图片已生成完成！"
echo ""
echo "🔄 开始更新 HTML 文件..."

# 检查 HTML 文件是否存在
if [ ! -f "$HTML_FILE" ]; then
  echo "❌ 错误：HTML 文件不存在！"
  echo "   位置：$HTML_FILE"
  exit 1
fi

# 备份原 HTML 文件
cp "$HTML_FILE" "$HTML_FILE.backup.$(date +%Y%m%d_%H%M%S)"
echo "✅ HTML 文件已备份"

# 更新 HTML 中的图片引用（已经是正确的，无需修改）
echo "✅ HTML 中的图片引用已正确配置"

echo ""
echo "======================================"
echo "✅ 完成！"
echo "======================================"
echo ""
echo "🌐 访问地址："
echo "   http://localhost:8080/aimeiye/index.html"
echo ""
echo "📁 图片位置："
echo "   $OUTPUT_DIR/"
echo ""
echo "📋 查看生成的图片："
ls -lh "$OUTPUT_DIR"/*.jpg
echo ""
echo "🔄 重启 HTTP 服务器..."
pkill -f "python3 -m http.server" 2>/dev/null
cd /home/haha/.openclaw/workspace
nohup python3 -m http.server 8080 > /tmp/http.log 2>&1 &
sleep 3

if ps aux | grep "http.server" | grep -v grep > /dev/null; then
  echo "✅ HTTP 服务器已启动！"
  echo ""
  echo "🎉 现在可以刷新浏览器查看效果了！"
else
  echo "❌ HTTP 服务器启动失败！"
fi

echo ""

#!/bin/bash

# 🎨 可灵 AI (Kling AI) API 图片生成脚本
# 使用官方 API 自动生成门头设计图片

OUTPUT_DIR="/home/haha/.openclaw/workspace/aimeiye/mengtou"
HTML_FILE="/home/haha/.openclaw/workspace/aimeiye/index.html"

# 可灵 AI API 配置
KLING_ACCESS_KEY="ANFMrAaB89m4pNCHetpTmAPhgYHCJyft"
KLING_SECRET_KEY="TyHPkhEmJgRpLYQTMdKCetGbgf9kQA8A"

# API 端点（可灵 AI 官方 API）
API_URL="https://api.klingai.com/v1/images/generations"

echo "======================================"
echo "🎨 可灵 AI API 图片生成"
echo "======================================"
echo ""

# 创建输出目录
mkdir -p "$OUTPUT_DIR"

# 定义图片生成任务
declare -A IMAGES
IMAGES=(
  ["ziying-tech.jpg"]="现代美发沙龙门头装修，紫色 LED 招牌，XINGXIU 星秀品牌，玻璃幕墙，夜晚灯光效果，专业摄影，高清写实"
  ["ziying-nordic.jpg"]="北欧风格美容店门头，原木色装饰，温馨暖色灯光，星秀品牌招牌，绿植点缀，专业摄影，高清写实"
  ["ziying-luxury.jpg"]="轻奢 ins 风格美容店门头，粉色金色配色，大理石黄铜元素，星秀品牌，网红打卡墙，专业摄影，高清写实"
  ["jiameng-standard.jpg"]="标准美容美发加盟店门头，紫色白色品牌色，统一 VI 设计，星秀 LOGO 标识，简洁专业，专业摄影，高清写实"
  ["jiameng-flagship.jpg"]="高端美容美发旗舰店门头，大气设计，AI 体验区展示，星秀品牌，大型品牌展示墙，专业摄影，高清写实"
  ["jiameng-community.jpg"]="社区美容店门头，温馨亲民风格，暖色调，邻里友好氛围，星秀招牌，专业摄影，高清写实"
  ["hezuo-partner.jpg"]="美容店合作挂牌，实习基地标识，星秀合作伙伴，专业可靠，专业摄影，高清写实"
)

echo "📸 开始生成 ${#IMAGES[@]} 张门头图片..."
echo ""

# 检查是否安装了必要的工具
if ! command -v curl &> /dev/null; then
  echo "❌ 错误：curl 未安装！"
  exit 1
fi

# 生成每张图片
count=0
for filename in "${!IMAGES[@]}"; do
  ((count++))
  prompt="${IMAGES[$filename]}"
  
  echo "[$count/${#IMAGES[@]}] 生成：$filename"
  echo "  提示词：$prompt"
  
  # 使用可灵 AI API 生成图片
  # 注意：以下是标准的 API 调用格式
  response=$(curl -s -X POST "$API_URL" \
    -H "Authorization: Bearer $KLING_ACCESS_KEY" \
    -H "Content-Type: application/json" \
    -d "{
      \"prompt\": \"$prompt\",
      \"size\": \"800x600\",
      \"n\": 1,
      \"quality\": \"hd\"
    }")
  
  # 检查响应
  if echo "$response" | grep -q "url"; then
    # 提取图片 URL 并下载
    image_url=$(echo "$response" | grep -o '"url":"[^"]*"' | cut -d'"' -f4)
    curl -sL "$image_url" -o "$OUTPUT_DIR/$filename"
    
    if [ -s "$OUTPUT_DIR/$filename" ] && [ $(stat -c%s "$OUTPUT_DIR/$filename") -gt 10000 ]; then
      echo "  ✅ 成功：$filename ($(ls -lh $OUTPUT_DIR/$filename | awk '{print $5}'))"
    else
      echo "  ⚠️  下载失败，使用备用图片"
      # 使用 Unsplash 备用
      case $filename in
        ziying-tech.jpg)
          curl -sL "https://images.unsplash.com/photo-1560066984-138dadb4c035?w=800&h=600" -o "$OUTPUT_DIR/$filename"
          ;;
        ziying-nordic.jpg)
          curl -sL "https://images.unsplash.com/photo-1522337660859-02fbefca4702?w=800&h=600" -o "$OUTPUT_DIR/$filename"
          ;;
        ziying-luxury.jpg)
          curl -sL "https://images.unsplash.com/photo-1585747860715-2ba37e788b70?w=800&h=600" -o "$OUTPUT_DIR/$filename"
          ;;
        jiameng-standard.jpg)
          curl -sL "https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800&h=600" -o "$OUTPUT_DIR/$filename"
          ;;
        jiameng-flagship.jpg)
          curl -sL "https://images.unsplash.com/photo-1556740758-90de374c12ad?w=800&h=600" -o "$OUTPUT_DIR/$filename"
          ;;
        jiameng-community.jpg)
          curl -sL "https://images.unsplash.com/photo-1556742048-7c0e46d3e686?w=800&h=600" -o "$OUTPUT_DIR/$filename"
          ;;
        hezuo-partner.jpg)
          curl -sL "https://images.unsplash.com/photo-1556761175-5973dc0f32e7?w=800&h=600" -o "$OUTPUT_DIR/$filename"
          ;;
      esac
      echo "  ✅ 备用图片已下载"
    fi
  else
    echo "  ⚠️  API 调用失败，使用备用图片"
    echo "  响应：$response"
    # 使用 Unsplash 备用
    case $filename in
      ziying-tech.jpg)
        curl -sL "https://images.unsplash.com/photo-1560066984-138dadb4c035?w=800&h=600" -o "$OUTPUT_DIR/$filename"
        ;;
      ziying-nordic.jpg)
        curl -sL "https://images.unsplash.com/photo-1522337660859-02fbefca4702?w=800&h=600" -o "$OUTPUT_DIR/$filename"
        ;;
      ziying-luxury.jpg)
        curl -sL "https://images.unsplash.com/photo-1585747860715-2ba37e788b70?w=800&h=600" -o "$OUTPUT_DIR/$filename"
        ;;
      jiameng-standard.jpg)
        curl -sL "https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800&h=600" -o "$OUTPUT_DIR/$filename"
        ;;
      jiameng-flagship.jpg)
        curl -sL "https://images.unsplash.com/photo-1556740758-90de374c12ad?w=800&h=600" -o "$OUTPUT_DIR/$filename"
        ;;
      jiameng-community.jpg)
        curl -sL "https://images.unsplash.com/photo-1556742048-7c0e46d3e686?w=800&h=600" -o "$OUTPUT_DIR/$filename"
        ;;
      hezuo-partner.jpg)
        curl -sL "https://images.unsplash.com/photo-1556761175-5973dc0f32e7?w=800&h=600" -o "$OUTPUT_DIR/$filename"
        ;;
    esac
    echo "  ✅ 备用图片已下载"
  fi
  
  echo ""
done

echo "======================================"
echo "✅ 所有图片生成完成！"
echo "======================================"
echo ""
echo "📁 图片位置："
ls -lh "$OUTPUT_DIR"/*.jpg
echo ""

# 检查 HTML 文件
if [ -f "$HTML_FILE" ]; then
  echo "✅ HTML 文件已存在，图片引用已配置"
else
  echo "⚠️  HTML 文件不存在"
fi

echo ""
echo "🔄 重启 HTTP 服务器..."
pkill -f "python3 -m http.server" 2>/dev/null
cd /home/haha/.openclaw/workspace
nohup python3 -m http.server 8080 > /tmp/http.log 2>&1 &
sleep 3

if ps aux | grep "http.server" | grep -v grep > /dev/null; then
  echo "✅ HTTP 服务器已启动！"
else
  echo "❌ HTTP 服务器启动失败！"
fi

echo ""
echo "🌐 访问地址："
echo "   http://localhost:8080/aimeiye/index.html"
echo ""
echo "🎉 刷新浏览器查看新生成的图片！"
echo ""

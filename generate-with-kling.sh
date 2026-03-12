#!/bin/bash

# 🎨 可灵 AI (Kling AI) 图片生成脚本
# 快手推出的 AI 图像生成模型

OUTPUT_DIR="/home/haha/.openclaw/workspace/aimeiye/mengtou"

echo "======================================"
echo "🎨 可灵 AI (Kling AI) 图片生成测试"
echo "======================================"
echo ""

mkdir -p "$OUTPUT_DIR"

# 可灵 AI API 配置
# 注意：可灵 AI 目前主要通过网页端使用
# API 访问需要申请内测资格

echo "📋 可灵 AI 访问方式："
echo ""
echo "方式一：网页端（推荐）"
echo "  网址：https://klingai.kuaishou.com/"
echo "  说明：直接访问网页端生成图片"
echo ""
echo "方式二：API（需要申请）"
echo "  需要申请 API 访问权限"
echo "  目前处于内测阶段"
echo ""

# 检查是否有可灵 API Token
if [ -n "$KLING_API_TOKEN" ]; then
  echo "✅ 检测到可灵 API Token，开始生成..."
  
  # 自营店 - 现代科技风
  echo "  生成：现代科技风门头..."
  curl -s -X POST "https://api.klingai.com/v1/images/generations" \
    -H "Authorization: Bearer $KLING_API_TOKEN" \
    -H "Content-Type: application/json" \
    -d '{
      "prompt": "现代美发沙龙门头装修，紫色 LED 招牌，XINGXIU 星秀品牌，玻璃幕墙，夜晚灯光效果，专业摄影，高清写实",
      "size": "800x600",
      "n": 1
    }' > "$OUTPUT_DIR/ziying-tech.jpg"
  
  if [ -s "$OUTPUT_DIR/ziying-tech.jpg" ] && [ $(stat -c%s "$OUTPUT_DIR/ziying-tech.jpg") -gt 10000 ]; then
    echo "  ✅ 现代科技风：ziying-tech.jpg"
  else
    echo "  ⚠️  API 调用失败"
  fi
  
else
  echo "⚠️  未检测到可灵 API Token"
  echo ""
  echo "📝 使用备用方案："
  echo "  1. 访问可灵 AI 网页端手动生成"
  echo "  2. 使用 Unsplash 图片（当前方案）"
  echo ""
  
  # 使用 Unsplash 备用
  echo "🔄 下载 Unsplash 图片..."
  curl -sL "https://images.unsplash.com/photo-1560066984-138dadb4c035?w=800&h=600" -o "$OUTPUT_DIR/ziying-tech.jpg"
  curl -sL "https://images.unsplash.com/photo-1522337660859-02fbefca4702?w=800&h=600" -o "$OUTPUT_DIR/ziying-nordic.jpg"
  curl -sL "https://images.unsplash.com/photo-1585747860715-2ba37e788b70?w=800&h=600" -o "$OUTPUT_DIR/ziying-luxury.jpg"
  curl -sL "https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800&h=600" -o "$OUTPUT_DIR/jiameng-standard.jpg"
  curl -sL "https://images.unsplash.com/photo-1556740758-90de374c12ad?w=800&h=600" -o "$OUTPUT_DIR/jiameng-flagship.jpg"
  curl -sL "https://images.unsplash.com/photo-1556742048-7c0e46d3e686?w=800&h=600" -o "$OUTPUT_DIR/jiameng-community.jpg"
  curl -sL "https://images.unsplash.com/photo-1556761175-5973dc0f32e7?w=800&h=600" -o "$OUTPUT_DIR/hezuo-partner.jpg"
  
  echo ""
  echo "✅ Unsplash 图片已下载！"
  ls -lh "$OUTPUT_DIR"/*.jpg
fi

echo ""
echo "======================================"
echo "📋 可灵 AI 网页端使用指南"
echo "======================================"
echo ""
echo "1. 访问可灵 AI："
echo "   https://klingai.kuaishou.com/"
echo ""
echo "2. 登录/注册快手账号"
echo ""
echo "3. 选择'AI 绘画'功能"
echo ""
echo "4. 输入提示词生成图片"
echo ""
echo "5. 下载图片并保存到："
echo "   /home/haha/.openclaw/workspace/aimeiye/mengtou/"
echo ""
echo "======================================"

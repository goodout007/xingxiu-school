#!/bin/bash

# 🎨 使用 Replicate API (SDXL Turbo) 生成图片
# SDXL Turbo 是 Stability AI 的超快图像生成模型

OUTPUT_DIR="/home/haha/.openclaw/workspace/aimeiye/mengtou"

echo "======================================"
echo "🎨 SDXL Turbo 图片生成"
echo "======================================"
echo ""

mkdir -p "$OUTPUT_DIR"

# Replicate API 配置
# 注意：需要设置 REPLICATE_API_TOKEN 环境变量
# export REPLICATE_API_TOKEN="r8_..."

if [ -z "$REPLICATE_API_TOKEN" ]; then
  echo "⚠️  未检测到 Replicate API Token"
  echo ""
  echo "📋 使用方法："
  echo "1. 访问 https://replicate.com 注册账号"
  echo "2. 获取 API Token: https://replicate.com/account/api-tokens"
  echo "3. 设置环境变量:"
  echo "   export REPLICATE_API_TOKEN=\"your_token_here\""
  echo ""
  echo "🔄 使用备用方案（Unsplash 图片）..."
  echo ""
  
  # 使用 Unsplash 备用
  curl -sL "https://images.unsplash.com/photo-1560066984-138dadb4c035?w=800&h=600" -o "$OUTPUT_DIR/ziying-tech.jpg"
  curl -sL "https://images.unsplash.com/photo-1522337660859-02fbefca4702?w=800&h=600" -o "$OUTPUT_DIR/ziying-nordic.jpg"
  curl -sL "https://images.unsplash.com/photo-1585747860715-2ba37e788b70?w=800&h=600" -o "$OUTPUT_DIR/ziying-luxury.jpg"
  curl -sL "https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800&h=600" -o "$OUTPUT_DIR/jiameng-standard.jpg"
  curl -sL "https://images.unsplash.com/photo-1556740758-90de374c12ad?w=800&h=600" -o "$OUTPUT_DIR/jiameng-flagship.jpg"
  curl -sL "https://images.unsplash.com/photo-1556742048-7c0e46d3e686?w=800&h=600" -o "$OUTPUT_DIR/jiameng-community.jpg"
  curl -sL "https://images.unsplash.com/photo-1556761175-5973dc0f32e7?w=800&h=600" -o "$OUTPUT_DIR/hezuo-partner.jpg"
  
  ls -lh "$OUTPUT_DIR"/*.jpg
  exit 0
fi

echo "📸 开始生成图片..."

# 使用 Replicate SDXL Turbo API
curl -s -X POST "https://api.replicate.com/v1/predictions" \
  -H "Authorization: Token $REPLICATE_API_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "version": "39ed52f2a78e934b3ba6e2a89f5b1c712de7dfea351df4979778f7e9332fd5ab",
    "input": {
      "prompt": "modern hair salon storefront, purple LED signage, XINGXIU brand, glass facade, professional photography",
      "width": 800,
      "height": 600
    }
  }'

echo ""
echo "✅ 请检查 API 响应..."

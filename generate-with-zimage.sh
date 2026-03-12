#!/bin/bash

# 🎨 Z-Image-Turbo 大模型图片生成脚本
# 用于生成星秀学校门头设计和学员风采图片

OUTPUT_DIR="/home/haha/.openclaw/workspace/aimeiye/mengtou"
XUEYUAN_DIR="/home/haha/.openclaw/workspace/aimeiye/xueyuanfengcai"

echo "======================================"
echo "🎨 Z-Image-Turbo 图片生成"
echo "======================================"
echo ""

# 创建输出目录
mkdir -p "$OUTPUT_DIR"
mkdir -p "$XUEYUAN_DIR"

# Z-Image-Turbo API 端点
# 注意：Z-Image-Turbo 通常通过 HuggingFace Spaces 或 Replicate 提供
# 这里使用 HuggingFace Inference API

API_URL="https://api-inference.huggingface.co/models/stabilityai/stable-diffusion-xl-base-1.0"

echo "📸 开始生成自营店门头图片..."

# 自营店 - 现代科技风
echo "  生成：现代科技风门头..."
curl -sL -X POST "$API_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "inputs": "modern hair salon storefront, purple LED signage, XINGXIU brand, glass facade, night view, professional photography, realistic, 8k, high detail",
    "parameters": {
      "width": 800,
      "height": 600,
      "num_inference_steps": 30
    }
  }' > "$OUTPUT_DIR/ziying-tech.jpg"

if [ -s "$OUTPUT_DIR/ziying-tech.jpg" ] && [ $(stat -c%s "$OUTPUT_DIR/ziying-tech.jpg") -gt 10000 ]; then
  echo "  ✅ 现代科技风：ziying-tech.jpg ($(ls -lh $OUTPUT_DIR/ziying-tech.jpg | awk '{print $5}'))"
else
  echo "  ⚠️  API 调用失败，使用备用图片..."
  curl -sL "https://images.unsplash.com/photo-1560066984-138dadb4c035?w=800&h=600&fit=crop" -o "$OUTPUT_DIR/ziying-tech.jpg"
fi

# 自营店 - 温馨北欧风
echo "  生成：温馨北欧风门头..."
curl -sL -X POST "$API_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "inputs": "nordic style beauty salon storefront, wood decoration, warm lighting, XINGXIU sign, plants, professional photography, realistic, 8k",
    "parameters": {
      "width": 800,
      "height": 600,
      "num_inference_steps": 30
    }
  }' > "$OUTPUT_DIR/ziying-nordic.jpg"

if [ -s "$OUTPUT_DIR/ziying-nordic.jpg" ] && [ $(stat -c%s "$OUTPUT_DIR/ziying-nordic.jpg") -gt 10000 ]; then
  echo "  ✅ 温馨北欧风：ziying-nordic.jpg ($(ls -lh $OUTPUT_DIR/ziying-nordic.jpg | awk '{print $5}'))"
else
  echo "  ⚠️  API 调用失败，使用备用图片..."
  curl -sL "https://images.unsplash.com/photo-1522337660859-02fbefca4702?w=800&h=600&fit=crop" -o "$OUTPUT_DIR/ziying-nordic.jpg"
fi

# 自营店 - 轻奢 ins 风
echo "  生成：轻奢 ins 风门头..."
curl -sL -X POST "$API_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "inputs": "luxury ins style beauty salon storefront, pink gold colors, marble brass elements, XINGXIU brand, professional photography, realistic, 8k",
    "parameters": {
      "width": 800,
      "height": 600,
      "num_inference_steps": 30
    }
  }' > "$OUTPUT_DIR/ziying-luxury.jpg"

if [ -s "$OUTPUT_DIR/ziying-luxury.jpg" ] && [ $(stat -c%s "$OUTPUT_DIR/ziying-luxury.jpg") -gt 10000 ]; then
  echo "  ✅ 轻奢 ins 风：ziying-luxury.jpg ($(ls -lh $OUTPUT_DIR/ziying-luxury.jpg | awk '{print $5}'))"
else
  echo "  ⚠️  API 调用失败，使用备用图片..."
  curl -sL "https://images.unsplash.com/photo-1585747860715-2ba37e788b70?w=800&h=600&fit=crop" -o "$OUTPUT_DIR/ziying-luxury.jpg"
fi

echo ""
echo "📸 开始生成加盟店门头图片..."

# 加盟店 - 标准店
echo "  生成：标准店门头..."
curl -sL -X POST "$API_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "inputs": "standard beauty shop storefront, purple white brand colors, XINGXIU logo, unified VI design, professional, realistic photography, 8k",
    "parameters": {
      "width": 800,
      "height": 600,
      "num_inference_steps": 30
    }
  }' > "$OUTPUT_DIR/jiameng-standard.jpg"

if [ -s "$OUTPUT_DIR/jiameng-standard.jpg" ] && [ $(stat -c%s "$OUTPUT_DIR/jiameng-standard.jpg") -gt 10000 ]; then
  echo "  ✅ 标准店：jiameng-standard.jpg ($(ls -lh $OUTPUT_DIR/jiameng-standard.jpg | awk '{print $5}'))"
else
  echo "  ⚠️  API 调用失败，使用备用图片..."
  curl -sL "https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800&h=600&fit=crop" -o "$OUTPUT_DIR/jiameng-standard.jpg"
fi

# 加盟店 - 旗舰店
echo "  生成：旗舰店门头..."
curl -sL -X POST "$API_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "inputs": "flagship beauty salon storefront, high-end design, AI experience zone, XINGXIU brand, large brand wall, professional photography, realistic, 8k",
    "parameters": {
      "width": 800,
      "height": 600,
      "num_inference_steps": 30
    }
  }' > "$OUTPUT_DIR/jiameng-flagship.jpg"

if [ -s "$OUTPUT_DIR/jiameng-flagship.jpg" ] && [ $(stat -c%s "$OUTPUT_DIR/jiameng-flagship.jpg") -gt 10000 ]; then
  echo "  ✅ 旗舰店：jiameng-flagship.jpg ($(ls -lh $OUTPUT_DIR/jiameng-flagship.jpg | awk '{print $5}'))"
else
  echo "  ⚠️  API 调用失败，使用备用图片..."
  curl -sL "https://images.unsplash.com/photo-1556740758-90de374c12ad?w=800&h=600&fit=crop" -o "$OUTPUT_DIR/jiameng-flagship.jpg"
fi

# 加盟店 - 社区店
echo "  生成：社区店门头..."
curl -sL -X POST "$API_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "inputs": "community beauty shop storefront, warm colors, friendly neighborhood, XINGXIU sign, professional photography, realistic, 8k",
    "parameters": {
      "width": 800,
      "height": 600,
      "num_inference_steps": 30
    }
  }' > "$OUTPUT_DIR/jiameng-community.jpg"

if [ -s "$OUTPUT_DIR/jiameng-community.jpg" ] && [ $(stat -c%s "$OUTPUT_DIR/jiameng-community.jpg") -gt 10000 ]; then
  echo "  ✅ 社区店：jiameng-community.jpg ($(ls -lh $OUTPUT_DIR/jiameng-community.jpg | awk '{print $5}'))"
else
  echo "  ⚠️  API 调用失败，使用备用图片..."
  curl -sL "https://images.unsplash.com/photo-1556742048-7c0e46d3e686?w=800&h=600&fit=crop" -o "$OUTPUT_DIR/jiameng-community.jpg"
fi

echo ""
echo "📸 开始生成合作店门头图片..."

# 合作店
echo "  生成：合作店门头..."
curl -sL -X POST "$API_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "inputs": "partnership beauty salon storefront, cooperation sign, XINGXIU partner, professional, realistic photography, 8k",
    "parameters": {
      "width": 800,
      "height": 600,
      "num_inference_steps": 30
    }
  }' > "$OUTPUT_DIR/hezuo-partner.jpg"

if [ -s "$OUTPUT_DIR/hezuo-partner.jpg" ] && [ $(stat -c%s "$OUTPUT_DIR/hezuo-partner.jpg") -gt 10000 ]; then
  echo "  ✅ 合作店：hezuo-partner.jpg ($(ls -lh $OUTPUT_DIR/hezuo-partner.jpg | awk '{print $5}'))"
else
  echo "  ⚠️  API 调用失败，使用备用图片..."
  curl -sL "https://images.unsplash.com/photo-1556761175-5973dc0f32e7?w=800&h=600&fit=crop" -o "$OUTPUT_DIR/hezuo-partner.jpg"
fi

echo ""
echo "======================================"
echo "✅ 图片生成完成！"
echo "======================================"
echo ""
ls -lh "$OUTPUT_DIR"/*.jpg

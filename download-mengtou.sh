#!/bin/bash

# 🎨 使用 Unsplash 免费图片库生成门头图片
# 这些是真实的高质量图片，可以立即使用

OUTPUT_DIR="/home/haha/.openclaw/workspace/aimeiye/mengtou"

echo "🎨 开始下载门头设计图片（Unsplash 免费图库）..."
echo "📁 保存位置：$OUTPUT_DIR"
echo ""

mkdir -p "$OUTPUT_DIR"

# 自营店 - 现代科技风
echo "📸 下载自营店图片..."
curl -sL "https://images.unsplash.com/photo-1560066984-138dadb4c035?w=800&h=600&fit=crop" -o "$OUTPUT_DIR/ziying-tech.jpg"
if [ -s "$OUTPUT_DIR/ziying-tech.jpg" ]; then echo "  ✅ 现代科技风：ziying-tech.jpg ($(ls -lh $OUTPUT_DIR/ziying-tech.jpg | awk '{print $5}'))"; else echo "  ❌ 失败"; fi

curl -sL "https://images.unsplash.com/photo-1522337660859-02fbefca4702?w=800&h=600&fit=crop" -o "$OUTPUT_DIR/ziying-nordic.jpg"
if [ -s "$OUTPUT_DIR/ziying-nordic.jpg" ]; then echo "  ✅ 温馨北欧风：ziying-nordic.jpg ($(ls -lh $OUTPUT_DIR/ziying-nordic.jpg | awk '{print $5}'))"; else echo "  ❌ 失败"; fi

curl -sL "https://images.unsplash.com/photo-1585747860715-2ba37e788b70?w=800&h=600&fit=crop" -o "$OUTPUT_DIR/ziying-luxury.jpg"
if [ -s "$OUTPUT_DIR/ziying-luxury.jpg" ]; then echo "  ✅ 轻奢 ins 风：ziying-luxury.jpg ($(ls -lh $OUTPUT_DIR/ziying-luxury.jpg | awk '{print $5}'))"; else echo "  ❌ 失败"; fi

# 加盟店
echo ""
echo "📸 下载加盟店图片..."
curl -sL "https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800&h=600&fit=crop" -o "$OUTPUT_DIR/jiameng-standard.jpg"
if [ -s "$OUTPUT_DIR/jiameng-standard.jpg" ]; then echo "  ✅ 标准店：jiameng-standard.jpg ($(ls -lh $OUTPUT_DIR/jiameng-standard.jpg | awk '{print $5}'))"; else echo "  ❌ 失败"; fi

curl -sL "https://images.unsplash.com/photo-1556740758-90de374c12ad?w=800&h=600&fit=crop" -o "$OUTPUT_DIR/jiameng-flagship.jpg"
if [ -s "$OUTPUT_DIR/jiameng-flagship.jpg" ]; then echo "  ✅ 旗舰店：jiameng-flagship.jpg ($(ls -lh $OUTPUT_DIR/jiameng-flagship.jpg | awk '{print $5}'))"; else echo "  ❌ 失败"; fi

curl -sL "https://images.unsplash.com/photo-1556742048-7c0e46d3e686?w=800&h=600&fit=crop" -o "$OUTPUT_DIR/jiameng-community.jpg"
if [ -s "$OUTPUT_DIR/jiameng-community.jpg" ]; then echo "  ✅ 社区店：jiameng-community.jpg ($(ls -lh $OUTPUT_DIR/jiameng-community.jpg | awk '{print $5}'))"; else echo "  ❌ 失败"; fi

# 合作店
echo ""
echo "📸 下载合作店图片..."
curl -sL "https://images.unsplash.com/photo-1556761175-5973dc0f32e7?w=800&h=600&fit=crop" -o "$OUTPUT_DIR/hezuo-partner.jpg"
if [ -s "$OUTPUT_DIR/hezuo-partner.jpg" ]; then echo "  ✅ 合作店：hezuo-partner.jpg ($(ls -lh $OUTPUT_DIR/hezuo-partner.jpg | awk '{print $5}'))"; else echo "  ❌ 失败"; fi

echo ""
echo "✅ 所有门头图片下载完成！"
echo ""
ls -lh "$OUTPUT_DIR"/*.jpg

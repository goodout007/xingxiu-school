#!/bin/bash

# 🎨 星秀学校 - 门头设计 AI 图片生成脚本
# 使用 Pollinations.ai 生成门头展示图片

OUTPUT_DIR="/home/haha/.openclaw/workspace/aimeiye/mengtou"

echo "🎨 开始生成门头设计 AI 图片..."
echo "📁 保存位置：$OUTPUT_DIR"
echo ""

# 创建输出目录
mkdir -p "$OUTPUT_DIR"

# 自营店 - 现代科技风
echo "📸 生成自营店门头图片..."
curl -sL "https://image.pollinations.ai/prompt/modern%20hair%20salon%20storefront%20purple%20LED%20signage%20XINGXIU%20brand%20glass%20facade%20night%20view%20professional%20photo?width=800&height=600&nologo=true&seed=1001" -o "$OUTPUT_DIR/ziying-tech.jpg"
echo "  ✅ 自营店 - 现代科技风：ziying-tech.jpg"

curl -sL "https://image.pollinations.ai/prompt/nordic%20style%20beauty%20salon%20storefront%20wood%20decoration%20warm%20lighting%20XINGXIU%20sign%20professional%20photo?width=800&height=600&nologo=true&seed=1002" -o "$OUTPUT_DIR/ziying-nordic.jpg"
echo "  ✅ 自营店 - 温馨北欧风：ziying-nordic.jpg"

curl -sL "https://image.pollinations.ai/prompt/luxury%20ins%20style%20beauty%20salon%20storefront%20pink%20gold%20marble%20brass%20elements%20XINGXIU%20brand%20professional%20photo?width=800&height=600&nologo=true&seed=1003" -o "$OUTPUT_DIR/ziying-luxury.jpg"
echo "  ✅ 自营店 - 轻奢 ins 风：ziying-luxury.jpg"

# 加盟店 - 标准店
echo ""
echo "📸 生成加盟店门头图片..."
curl -sL "https://image.pollinations.ai/prompt/standard%20beauty%20shop%20storefront%20purple%20white%20brand%20colors%20XINGXIU%20logo%20unified%20VI%20design%20professional%20photo?width=800&height=600&nologo=true&seed=2001" -o "$OUTPUT_DIR/jiameng-standard.jpg"
echo "  ✅ 加盟店 - 标准店：jiameng-standard.jpg"

curl -sL "https://image.pollinations.ai/prompt/flagship%20beauty%20salon%20storefront%20high-end%20design%20AI%20experience%20zone%20XINGXIU%20brand%20professional%20photo?width=800&height=600&nologo=true&seed=2002" -o "$OUTPUT_DIR/jiameng-flagship.jpg"
echo "  ✅ 加盟店 - 旗舰店：jiameng-flagship.jpg"

curl -sL "https://image.pollinations.ai/prompt/community%20beauty%20shop%20storefront%20warm%20colors%20friendly%20neighborhood%20XINGXIU%20sign%20professional%20photo?width=800&height=600&nologo=true&seed=2003" -o "$OUTPUT_DIR/jiameng-community.jpg"
echo "  ✅ 加盟店 - 社区店：jiameng-community.jpg"

# 合作店
echo ""
echo "📸 生成合作店门头图片..."
curl -sL "https://image.pollinations.ai/prompt/partnership%20beauty%20salon%20storefront%20cooperation%20sign%20XINGXIU%20partner%20professional%20photo?width=800&height=600&nologo=true&seed=3001" -o "$OUTPUT_DIR/hezuo-partner.jpg"
echo "  ✅ 合作店 - 合作门店：hezuo-partner.jpg"

echo ""
echo "✅ 所有门头设计图片生成完成！"
echo ""
ls -lh "$OUTPUT_DIR"/*.jpg

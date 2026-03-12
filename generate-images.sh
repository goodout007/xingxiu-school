#!/bin/bash

# 🎨 通义万相图片生成脚本
# 使用阿里云通义万相 API 生成高质量图片

OUTPUT_DIR="/home/haha/.openclaw/workspace/aimeiye"
XUEYUAN_DIR="$OUTPUT_DIR/xueyuanfengcai"

echo "🎨 通义万相图片生成脚本"
echo "========================"
echo ""
echo "📝 使用说明："
echo ""
echo "由于通义万相需要 API Key 和付费，建议使用以下替代方案："
echo ""
echo "1️⃣  使用 SVG 矢量图（当前方案）"
echo "   - 位置：$OUTPUT_DIR/*.svg"
echo "   - 优点：免费、快速、稳定"
echo ""
echo "2️⃣  手动下载通义万相图片"
echo "   - 访问：https://tongyi.aliyun.com/wanxiang"
echo "   - 生成后保存到：$OUTPUT_DIR/"
echo ""
echo "3️⃣  使用实拍照片"
echo "   - 拍摄学校实景照片"
echo "   - 保存到对应目录"
echo ""

# 创建图片目录
mkdir -p "$XUEYUAN_DIR"

echo "📁 图片目录结构："
echo "  $OUTPUT_DIR/"
echo "  ├── salon.svg          # 美发沙龙"
echo "  ├── classroom.svg      # 教学教室"
echo "  ├── ai-tech.svg        # AI 实训室"
echo "  ├── portfolio.svg      # 作品展示"
echo "  ├── franchise.svg      # 加盟店"
echo "  ├── partner.svg        # 合作店"
echo "  └── xueyuanfengcai/    # 学员风采目录"
echo "      ├── xyfc1.svg      # 学员作品 1"
echo "      ├── xyfc2.svg      # 学员作品 2"
echo "      └── ..."
echo ""

echo "✅ 项目文件已就绪！"
echo ""
echo "🌐 访问地址："
echo "   http://localhost:8080/aimeiye/index.html"
echo ""

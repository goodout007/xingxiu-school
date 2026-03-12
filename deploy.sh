#!/bin/bash

# 星秀学校页面 - 快速部署脚本
# 支持：GitHub Pages, Vercel, Netlify

cd /home/haha/.openclaw/workspace/aimeiye

echo "╔════════════════════════════════════════════════════╗"
echo "║     🚀 星秀学校页面 - 快速部署工具                 ║"
echo "╚════════════════════════════════════════════════════╝"
echo ""

# 检查文件
if [ ! -f "index.html" ]; then
    echo "❌ 错误：index.html 不存在"
    exit 1
fi

echo "✅ 检查文件..."
echo "   📄 index.html"
echo "   📁 images/ ($(ls images/*.jpg 2>/dev/null | wc -l) 张图片)"
echo ""

# 计算总大小
TOTAL_SIZE=$(du -sh . 2>/dev/null | cut -f1)
echo "📦 总大小：$TOTAL_SIZE"
echo ""

# 初始化 git
if [ ! -d ".git" ]; then
    echo "📦 初始化 Git 仓库..."
    git init
    git add .
    git commit -m "星秀职业培训学校宣传页面 - $(date +%Y-%m-%d)"
    echo "✅ Git 仓库初始化完成"
    echo ""
fi

# 显示部署选项
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "请选择部署方式："
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "  1️⃣  GitHub Pages（免费，永久）"
echo "  2️⃣  Vercel（推荐，速度快）"
echo "  3️⃣  Netlify（最简单，拖拽部署）"
echo "  4️⃣  Cloudflare Pages（国内访问快）"
echo "  5️⃣  生成本地预览二维码"
echo "  0️⃣  退出"
echo ""
read -p "请输入选项 (1-5): " choice

case $choice in
    1)
        echo ""
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo "📌 GitHub Pages 部署指南"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo ""
        echo "步骤 1: 在 GitHub 创建新仓库"
        echo "   👉 https://github.com/new"
        echo "   仓库名建议：xingxiu-school"
        echo ""
        read -p "请输入你的 GitHub 用户名：" gh_user
        read -p "请输入仓库名 (默认 xingxiu-school):" repo_name
        repo_name=${repo_name:-xingxiu-school}
        
        echo ""
        echo "步骤 2: 推送代码到 GitHub"
        echo ""
        echo "   执行以下命令："
        echo ""
        echo "   git remote add origin https://github.com/$gh_user/$repo_name.git"
        echo "   git branch -M main"
        echo "   git push -u origin main"
        echo ""
        
        read -p "是否现在推送？(y/n): " confirm
        if [ "$confirm" == "y" ]; then
            git remote add origin https://github.com/$gh_user/$repo_name.git 2>/dev/null || true
            git branch -M main 2>/dev/null || true
            git push -u origin main
            echo ""
            echo "✅ 推送完成！"
        fi
        
        echo ""
        echo "步骤 3: 启用 GitHub Pages"
        echo "   👉 https://github.com/$gh_user/$repo_name/settings/pages"
        echo "   Source 选择：main 分支"
        echo "   点击 Save"
        echo ""
        echo "步骤 4: 等待部署（约 1-2 分钟）"
        echo ""
        echo "🎉 完成后访问链接："
        echo "   https://$gh_user.github.io/$repo_name/"
        echo ""
        
        # 生成二维码
        if command -v qrencode &> /dev/null; then
            echo "📱 生成二维码..."
            qrencode -o qrcode_github.png "https://$gh_user.github.io/$repo_name/"
            echo "✅ 二维码已保存：qrcode_github.png"
        fi
        ;;
        
    2)
        echo ""
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo "📌 Vercel 部署指南"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo ""
        echo "步骤 1: 访问 Vercel"
        echo "   👉 https://vercel.com"
        echo ""
        echo "步骤 2: 使用 GitHub 账号登录"
        echo ""
        echo "步骤 3: 点击 'Add New Project'"
        echo ""
        echo "步骤 4: 导入刚才创建的 GitHub 仓库"
        echo ""
        echo "步骤 5: 点击 'Deploy'"
        echo ""
        echo "🎉 部署完成后获得链接："
        echo "   https://xingxiu-school.vercel.app"
        echo ""
        echo "💡 提示：Vercel 自动 HTTPS，全球 CDN 加速，国内访问较快"
        ;;
        
    3)
        echo ""
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo "📌 Netlify 部署指南（最简单）"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo ""
        echo "步骤 1: 访问 Netlify Drop"
        echo "   👉 https://app.netlify.com/drop"
        echo ""
        echo "步骤 2: 将文件夹拖到页面中"
        echo "   拖拽：/home/haha/.openclaw/workspace/aimeiye"
        echo ""
        echo "步骤 3: 等待上传完成（约 30 秒）"
        echo ""
        echo "🎉 获得临时链接，注册账号可绑定自定义域名"
        echo ""
        echo "💡 提示：无需 Git，最简单快速"
        ;;
        
    4)
        echo ""
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo "📌 Cloudflare Pages 部署指南"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo ""
        echo "步骤 1: 访问 Cloudflare Pages"
        echo "   👉 https://pages.cloudflare.com"
        echo ""
        echo "步骤 2: 登录 Cloudflare 账号"
        echo ""
        echo "步骤 3: 点击 'Create a project'"
        echo ""
        echo "步骤 4: 连接 GitHub，选择仓库"
        echo ""
        echo "步骤 5: 点击 'Begin setup' → 'Save and Deploy'"
        echo ""
        echo "🎉 部署完成后获得链接："
        echo "   https://xingxiu-school.pages.dev"
        echo ""
        echo "💡 提示：Cloudflare CDN，国内访问速度快"
        ;;
        
    5)
        echo ""
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo "📱 生成本地预览二维码"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo ""
        
        # 获取本机 IP
        LOCAL_IP=$(hostname -I | awk '{print $1}')
        PREVIEW_URL="http://$LOCAL_IP:8080"
        
        echo "本地预览链接：$PREVIEW_URL"
        echo ""
        
        if command -v qrencode &> /dev/null; then
            qrencode -o qrcode_local.png "$PREVIEW_URL"
            echo "✅ 二维码已保存：qrcode_local.png"
            echo ""
            echo "💡 提示：确保 HTTP 服务器正在运行（端口 8080）"
        else
            echo "⚠️ 未安装 qrencode，请执行：sudo apt install qrencode"
        fi
        ;;
        
    0)
        echo "👋 退出"
        exit 0
        ;;
        
    *)
        echo "❌ 无效选项"
        exit 1
        ;;
esac

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ 部署指南完成！"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📖 详细文档：部署指南.md"
echo ""

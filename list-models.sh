#!/bin/bash

# 查询通义千问可用模型列表
API_KEY="sk-4a381070302c49728393b142e7baf0af"
API_URL="https://dashscope.aliyuncs.com/api/v1/models"

echo "🔍 查询通义千问（阿里云百炼）可用模型..."
echo ""

# 获取模型列表
RESP=$(curl -s -X GET "$API_URL?page_size=100" \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json")

TOTAL=$(echo "$RESP" | jq -r '.output.total // 0')
PAGE_NO=$(echo "$RESP" | jq -r '.output.page_no // 1')
PAGE_SIZE=$(echo "$RESP" | jq -r '.output.page_size // 20')

echo "📊 模型总数：$TOTAL"
echo "📄 当前页：$PAGE_NO / $PAGE_SIZE"
echo ""

# 分类统计
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📋 模型分类统计"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo "$RESP" | jq -r '.output.models[].model' | while read model; do
    # 提取模型前缀
    prefix=$(echo "$model" | cut -d'-' -f1-2)
    echo "$prefix"
done | sort | uniq -c | sort -rn | head -20

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🤖 通义千问文本对话模型"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "$RESP" | jq -r '.output.models[] | select(.model | test("qwen"; "i")) | "\(.model) - \(.name)"' | head -20

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎨 通义万相图片生成模型"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "$RESP" | jq -r '.output.models[] | select(.model | test("image|wanx"; "i")) | "\(.model) - \(.name)"' | head -20

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "👁️ 视觉语言模型"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "$RESP" | jq -r '.output.models[] | select(.model | test("vl|vision"; "i")) | "\(.model) - \(.name)"' | head -15

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔊 语音/TTS 模型"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "$RESP" | jq -r '.output.models[] | select(.model | test("tts|voice"; "i")) | "\(.model) - \(.name)"' | head -10

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📝 Embedding/向量模型"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "$RESP" | jq -r '.output.models[] | select(.model | test("embedding"; "i")) | "\(.model) - \(.name)"' | head -10

echo ""
echo "💡 当前使用的模型：qwen3.5-plus"

#!/bin/bash

SRC_DIR="resource/FreeSpacePro/docs"
DST_DIR="web"

if [ ! -d "$SRC_DIR" ]; then
    echo "错误: 源目录 $SRC_DIR 不存在"
    exit 1
fi

if [ ! -d "$DST_DIR" ]; then
    echo "错误: 目标目录 $DST_DIR 不存在"
    exit 1
fi

# 复制所有 html 文件
html_files=$(find "$SRC_DIR" -maxdepth 1 -name "*.html" -type f)

if [ -z "$html_files" ]; then
    echo "未找到任何 .html 文件"
    exit 0
fi

count=0
for f in $html_files; do
    cp "$f" "$DST_DIR/"
    echo "已复制: $f -> $DST_DIR/"
    count=$((count + 1))
done

echo "共复制 $count 个 .html 文件到 $DST_DIR/"

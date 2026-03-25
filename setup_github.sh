#!/bin/bash

# GitHub 仓库设置脚本
# 在 GitHub 上创建仓库后，执行此脚本连接本地仓库

echo "======================================"
echo "GitHub 仓库连接脚本"
echo "======================================"
echo ""

# 设置主分支名称
git branch -M main

# 添加远程仓库（默认为 repo）
git remote add origin git@github.com:yudeshu008/repo.git

echo "✅ 远程仓库已配置"
echo ""
echo "现在执行推送命令："
echo "git push -u origin main"
echo ""

# 询问是否立即推送
read -p "是否立即推送到 GitHub？(y/n): " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    git push -u origin main
    echo ""
    echo "✅ 代码已成功推送到 GitHub！"
    echo "访问仓库：https://github.com/yudeshu008/repo"
else
    echo ""
    echo "稍后可以使用以下命令推送："
    echo "git push -u origin main"
fi
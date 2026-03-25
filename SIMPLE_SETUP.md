# 🚀 最简 GitHub 仓库设置指南

## 方法一：浏览器创建（推荐，30秒）

### 步骤：

1. **复制这个链接到浏览器**：
   ```
   https://github.com/new
   ```

2. **填写表单**（已预填，只需确认）：
   - **Repository name**: `repo`
   - **Description**: `我的新项目`
   - **Public/Private**: 随意选择
   - **⚠️ 不要勾选任何选项**（不要添加 README、.gitignore、License）

3. **点击** "Create repository" 按钮

4. **复制并执行这个命令**（创建仓库后）：
   ```bash
   git remote add origin git@github.com:yudeshu008/repo.git && git branch -M main && git push -u origin main
   ```

---

## 方法二：使用设置脚本

在 GitHub 上创建仓库后，执行：
```bash
./setup_github.sh
```

---

## 验证成功

执行完成后，访问：https://github.com/yudeshu008/repo

看到您的代码文件就说明成功了！

---

## 常见问题

**Q: 推送时提示 "Permission denied"**
A: 检查 SSH 密钥是否正确添加到 GitHub

**Q: 提示 "Repository not found"**
A: 确认仓库名称是否为 `repo`

**Q: 想用其他仓库名称**
A: 在命令中替换 `repo` 为您的仓库名，例如 `my-project`
# GitHub 仓库创建指南

## 当前状态

✅ 本地 Git 仓库已仓库已初始化
✅ 已创建初始提交
✅ SSH 密钥配置完成
✅ 需要在 GitHub 上创建远程仓库

## 下一步：在 GitHub 上创建仓库

### 方式一：通过 GitHub 网页创建（推荐）

1. 访问：https://github.com/new
2. 设置仓库信息：
   - **Repository name**: `repo` (或您喜欢的名称)
   - **Description**: `我的新项目`
   - **Public/Private**: 选择公开或私有
   - **⚠️ 不要勾选**: "Add a README file", "Add .gitignore", "Choose a license"
3. 点击 "Create repository"

### 方式二：通过 GitHub CLI 创建（如果有 gh 命令）

```bash
gh repo create repo --public --description "我的新项目" --source=. --remote=origin
```

## 仓库创建完成后，执行以下命令

### 如果仓库名是 repo：

```bash
git branch -M main
git remote add origin git@github.com:yudeshu008/repo.git
git push -u origin main
```

### 如果仓库名是其他名称（例如 my-project）：

```bash
git branch -M main
git remote add origin git@github.com:yudeshu008/my-project.git
git push -u origin main
```

## 验证连接

创建并推送后，访问您的仓库页面查看代码：
- https://github.com/yudeshu008/仓库名称

## 常用 Git 命令

```bash
# 查看状态
git status

# 查看提交历史
git log --oneline

# 查看远程仓库
git remote -v

# 拉取最新代码
git pull origin main

# 推送代码
git push origin main

# 创建新分支
git checkout -b feature/new-feature
```

## 提示

- 首次推送可能需要确认 SSH 主机密钥，输入 `yes` 即可
- 如果遇到权限问题，检查 SSH 密钥是否正确添加到 GitHub
- 确保 GitHub 仓库名称与命令中的名称一致
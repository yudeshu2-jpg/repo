# 🔐 HTTPS 推送指南

## 问题

命令行无法交互式输入用户名和 token。

## 解决方案：使用 Git 凭证存储

### 方法一：配置凭证助手（推荐）

在终端中执行以下命令：

```bash
# 配置 Git 使用凭证存储
git config --global credential.helper store

# 然后推送（会提示输入一次）
git push -u origin main
```

**第一次会提示输入：**
- Username: `yudeshu008`
- Password: `（粘贴您的 Personal Access Token）`

**之后会自动保存，无需再次输入。**

---

### 方法二：使用 URL 包含凭证

**创建 Personal Access Token：**
1. 访问：https://github.com/settings/tokens
2. 点击 "Generate new token (classic)"
3. 名称：`CodeBuddy-Push`
4. 勾选 `repo` 权限
5. 生成并复制 token

**然后执行：**
```bash
# 将 token 替换为实际的 token
git remote set-url origin https://TOKEN@github.com/yudeshu008/repo.git

# 然后推送
git push -u origin main
```

---

### 方法三：临时使用环境变量

```bash
# 设置用户名和 token（在终端中执行）
GIT_ASKPASS=echo git push -u origin main
```

---

## 推荐：方法一（最简单）

**步骤：**

1. 在您的终端中执行：
   ```bash
   cd /Users/yudeshu008/CodeBuddy/20260325150512
   git config --global credential.helper store
   git push -u origin main
   ```

2. 当提示输入时：
   - Username: `yudeshu008`
   - Password: `粘贴您的 Personal Access Token`

3. 完成！

---

## 创建 Personal Access Token 详细步骤

1. 访问：https://github.com/settings/tokens/new
2. **Note**: 输入 `CodeBuddy-Push`
3. **Expiration**: 选择有效期（建议选择 `No expiration`）
4. **Select scopes**: 勾选 `repo`（这会自动勾选所有子选项）
5. 点击底部的 **"Generate token"**
6. **立即复制 token**（格式如：`ghp_xxxxxxxxxxxx`）

---

## 验证成功

推送成功后，访问：https://github.com/yudeshu008/repo

您应该能看到：
- README.md
- .gitignore
- GITHUB_SETUP_GUIDE.md
- SIMPLE_SETUP.md
- TROUBLESHOOT.md

---

## 当前状态

✅ 已切换到 HTTPS
✅ 远程仓库已配置
⏳ 等待凭证信息以完成推送

## 快速操作

如果您已经创建了 Personal Access Token，可以直接在终端执行：

```bash
cd /Users/yudeshu008/CodeBuddy/20260325150512
git config --global credential.helper store
git push -u origin main
```

然后输入用户名和 token 即可。

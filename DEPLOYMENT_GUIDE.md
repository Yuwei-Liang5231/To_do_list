# 部署指南

本指南将帮助您将待办事项管理工具部署到GitHub Pages或其他Web服务器上。

## 部署到GitHub Pages

GitHub Pages是GitHub提供的免费静态网站托管服务，非常适合部署我们的待办事项管理工具。

### 步骤1：创建GitHub仓库
1. 登录您的GitHub账号
2. 点击右上角的 **+** 按钮，选择 **New repository**
3. 填写仓库名称（例如：todo-list-app）
4. 选择 **Public** 或 **Private**（注意：只有Public仓库的GitHub Pages是完全免费的）
5. 点击 **Create repository** 按钮

### 步骤2：准备项目文件
确保您的项目包含以下文件和目录结构：
```
/todo-list-app
  /src
    /css
      styles.css
    /js
      taskManager.js
      app.js
    /tests
      taskManager.test.js
  index.html
  README.md
  deployment-guide.md
```

### 步骤3：将项目推送到GitHub
1. 在您的本地项目目录中打开终端
2. 初始化Git仓库（如果尚未初始化）：
   ```bash
   git init
   ```
3. 添加所有文件到暂存区：
   ```bash
   git add .
   ```
4. 提交更改：
   ```bash
   git commit -m "Initial commit"
   ```
5. 连接到GitHub仓库：
   ```bash
   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
   ```
   （请替换YOUR_USERNAME和YOUR_REPOSITORY为您的GitHub用户名和仓库名）
6. 推送到GitHub：
   ```bash
   git push -u origin main
   ```

### 步骤4：配置GitHub Pages
1. 进入您的GitHub仓库页面
2. 点击 **Settings** 选项卡
3. 在左侧菜单中点击 **Pages**
4. 在 **Source** 部分，从 **None** 下拉菜单中选择 **main** 分支
5. 如果您的HTML文件在根目录，保持 **/(root)** 选项；如果在其他目录，请选择相应目录
6. 点击 **Save** 按钮
7. 等待几分钟，GitHub Pages将生成您的网站URL

### 步骤5：访问您的网站
配置完成后，您可以通过GitHub提供的URL访问您的待办事项管理工具。URL格式通常为：
```
https://YOUR_USERNAME.github.io/YOUR_REPOSITORY/
```

## 部署到其他Web服务器

如果您想将应用部署到自己的Web服务器或其他托管平台，可以按照以下步骤操作：

### 步骤1：准备项目文件
确保您的项目文件完整，包括所有HTML、CSS、JavaScript文件以及必要的资源。

### 步骤2：上传文件到Web服务器

#### 使用FTP/SFTP
1. 使用FTP或SFTP客户端（如FileZilla）连接到您的Web服务器
2. 将项目文件上传到服务器的Web根目录或您选择的子目录

#### 使用SSH
```bash
scp -r /path/to/your/project username@your-server.com:/path/to/web/root
```

#### 使用托管平台的上传功能
大多数Web托管平台（如Netlify、Vercel、Heroku等）都提供了简单的文件上传界面或CLI工具。请参考您选择平台的文档。

### 步骤3：配置服务器（如需）
对于静态网站（如我们的待办事项管理工具），通常不需要特殊的服务器配置。只要确保Web服务器正确处理HTML、CSS和JavaScript文件即可。

### 步骤4：访问您的网站
上传完成后，您可以通过服务器的域名或IP地址访问您的待办事项管理工具。

## 注意事项

1. **数据存储**：本应用使用浏览器的localStorage存储数据，所有数据仅保存在用户的本地设备上，不会上传到服务器。

2. **跨域问题**：如果您的应用需要从其他域名加载资源，请确保服务器配置了适当的CORS（跨域资源共享）策略。

3. **HTTPS**：为了确保用户数据的安全，建议在生产环境中使用HTTPS协议。GitHub Pages默认提供HTTPS。

4. **缓存策略**：为了获得最佳性能，您可能需要配置适当的缓存策略。可以通过添加`.htaccess`文件（Apache服务器）或`nginx.conf`文件（Nginx服务器）来实现。

5. **SEO优化**：虽然这是一个单页应用，但您可以通过添加适当的meta标签和结构化数据来提高搜索引擎可见性。

## 更新部署

当您对应用进行修改后，需要更新部署：

### GitHub Pages
1. 提交您的更改到本地Git仓库
2. 推送到GitHub：
   ```bash
   git push origin main
   ```
3. GitHub Pages将自动更新您的网站（可能需要几分钟）

### 其他Web服务器
重复步骤2中的文件上传过程，覆盖服务器上的旧文件。

## 故障排除

### 页面无法加载或显示不正确
- 检查文件路径是否正确
- 确保所有CSS和JavaScript文件都已正确上传
- 清除浏览器缓存并重新加载页面

### 功能不正常
- 打开浏览器控制台（按F12）查看是否有错误信息
- 检查JavaScript代码中是否有语法错误或逻辑问题
- 确认localStorage是否正常工作

### GitHub Pages部署问题
- 确认您选择了正确的分支和目录
- 检查仓库是否有`.github/workflows`目录中的工作流文件（如果使用GitHub Actions）
- 查看GitHub Pages的部署状态和错误信息

## 高级配置

### 自定义域名
如果您想使用自定义域名访问您的应用：

#### GitHub Pages
1. 在您的域名注册商处，添加CNAME记录指向`YOUR_USERNAME.github.io`
2. 在GitHub仓库的Pages设置中，输入您的自定义域名并保存

#### 其他Web服务器
参考您的Web服务器或托管平台的文档，配置自定义域名。

### 添加Google Analytics
要添加Google Analytics跟踪：
1. 在[Google Analytics](https://analytics.google.com/)注册并获取跟踪ID
2. 将跟踪代码添加到`index.html`文件的`<head>`部分

### 性能优化
- 压缩CSS和JavaScript文件
- 使用CDN加载第三方资源
- 优化图像资源（如果您添加了图像）
- 考虑使用服务工作线程（Service Worker）实现离线访问

## 总结

部署待办事项管理工具是一个简单的过程，只需几个步骤即可完成。无论是使用GitHub Pages还是其他Web服务器，本指南都提供了详细的说明，帮助您成功部署应用并提供给用户访问。

如果您在部署过程中遇到任何问题，请随时查阅相关平台的官方文档或寻求技术支持。
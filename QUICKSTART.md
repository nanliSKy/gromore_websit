# ⚡ 快速开始指南

5 分钟内让你的 GroMore Flutter Plugin 官网上线！

## 🎯 第一步：预览网站

### 选项 A：直接打开（最简单）
1. 双击 `index.html` 文件
2. 在浏览器中查看效果

### 选项 B：本地服务器（推荐）
1. 双击 `start.bat`
2. 等待服务器启动
3. 浏览器访问 http://localhost:8000

### 选项 C：VS Code Live Server
1. 安装 Live Server 扩展
2. 右键 `index.html`
3. 选择 "Open with Live Server"

## 🎨 第二步：个性化定制

### 1. 修改联系方式

**添加微信二维码**

在 `index.html` 中找到：
```html
<div class="qr-placeholder">
    <span>📱</span>
    <p>微信二维码</p>
    <small>微信号: Ayiboz</small>
</div>
```

替换为：
```html
<img src="images/wechat-qr.jpg" alt="微信二维码" style="width: 200px; height: 200px; border-radius: 1rem;">
```

**更新邮箱**（如果需要）

搜索 `nanli0709@foxmail.com` 并替换为你的邮箱。

### 2. 修改 GitHub 链接

搜索 `nanliSKy/gromore_flutter_plugin` 并替换为你的仓库路径。

### 3. 自定义颜色主题（可选）

编辑 `styles.css` 文件顶部的变量：

```css
:root {
    --primary: #6366f1;        /* 改成你喜欢的主色 */
    --secondary: #8b5cf6;      /* 次要色 */
    --accent: #ec4899;         /* 强调色 */
}
```

### 4. 添加实际截图（可选）

1. 将截图放入 `images/` 文件夹（需要创建）
2. 在 HTML 中更新图片路径

## 🚀 第三步：部署上线

### 选项 A：Netlify（推荐，最简单）

1. 访问 https://www.netlify.com/
2. 注册/登录账号
3. 点击 "Add new site" → "Import an existing project"
4. 选择你的 Git 提供商（GitHub/GitLab/Bitbucket）
5. 选择仓库
6. 配置：
   - Build command: 留空
   - Publish directory: `website`
7. 点击 "Deploy site"
8. 完成！🎉

**自定义域名**：
- 在 Netlify 控制台 → Domain settings
- 添加你的域名
- 按指示配置 DNS

### 选项 B：GitHub Pages（免费）

1. 双击运行 `deploy-github-pages.bat`
2. 确认部署
3. 在 GitHub 仓库 Settings → Pages
4. 选择 `gh-pages` 分支
5. 保存
6. 访问 `https://[username].github.io/[repository]/`

### 选项 C：Vercel（快速）

1. 访问 https://vercel.com/
2. 注册/登录
3. 点击 "Add New" → "Project"
4. 导入 Git 仓库
5. 配置：
   - Framework Preset: Other
   - Root Directory: `website`
6. 点击 "Deploy"
7. 完成！🎉

## ✅ 检查清单

部署前确认：

- [ ] 已修改联系方式（微信、邮箱）
- [ ] 已更新 GitHub 仓库链接
- [ ] 已测试移动端显示效果
- [ ] 已测试所有链接是否正常
- [ ] 已测试代码复制功能
- [ ] 已检查拼写错误
- [ ] 已添加真实的微信二维码（如果有）

## 📊 部署后优化

### 1. 提交站点地图

编辑 `sitemap.xml`，将 `your-domain.com` 替换为实际域名，然后提交到：

- [Google Search Console](https://search.google.com/search-console)
- [百度站长平台](https://ziyuan.baidu.com/)
- [Bing Webmaster](https://www.bing.com/webmasters)

### 2. 添加分析工具

在 `index.html` 的 `</head>` 前添加：

**Google Analytics**：
```html
<script async src="https://www.googletagmanager.com/gtag/js?id=GA_ID"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'GA_ID');
</script>
```

**百度统计**：
```html
<script>
var _hmt = _hmt || [];
(function() {
  var hm = document.createElement("script");
  hm.src = "https://hm.baidu.com/hm.js?YOUR_ID";
  var s = document.getElementsByTagName("script")[0]; 
  s.parentNode.insertBefore(hm, s);
})();
</script>
```

### 3. 启用 CDN（可选）

推荐使用 Cloudflare：
1. 注册 Cloudflare 账号
2. 添加你的域名
3. 更新 DNS 服务器
4. 启用 SSL/TLS
5. 自动获得 CDN 加速

## 🎉 完成！

现在你的官网已经上线了！

### 下一步：

1. **推广**
   - 分享到社交媒体
   - 发布到技术社区
   - 添加到 README.md

2. **监控**
   - 查看访问数据
   - 收集用户反馈
   - 持续优化内容

3. **迭代**
   - 添加更多内容
   - 优化 SEO
   - 提升性能

## 💡 小技巧

### 快速测试移动端效果
1. 打开 Chrome 开发者工具（F12）
2. 点击设备工具栏图标（Ctrl+Shift+M）
3. 选择不同的设备预览

### 检查 SEO
使用这些工具检查：
- [Google PageSpeed Insights](https://pagespeed.web.dev/)
- [GTmetrix](https://gtmetrix.com/)
- [Lighthouse](https://developers.google.com/web/tools/lighthouse)

### 压缩资源
使用这些工具优化：
- CSS: [CSS Minifier](https://cssminifier.com/)
- JS: [JavaScript Minifier](https://javascript-minifier.com/)
- 图片: [TinyPNG](https://tinypng.com/)

## ❓ 遇到问题？

### 常见问题

**Q: 本地服务器启动失败**
A: 确保已安装 Python，或使用其他方式预览

**Q: 部署后样式不显示**
A: 检查文件路径，确保 CSS/JS 文件路径正确

**Q: GitHub Pages 404 错误**
A: 确认 gh-pages 分支已创建并在 Settings 中配置

**Q: 移动端菜单无法点击**
A: 检查 JavaScript 是否正确加载

### 获取帮助

- 📧 Email: nanli0709@foxmail.com
- 💬 微信: Ayiboz
- 🐛 Issues: [GitHub](https://github.com/nanliSKy/gromore_flutter_plugin/issues)

---

**祝你部署顺利！🚀**

如果遇到任何问题，随时联系我们。

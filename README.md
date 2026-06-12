# GroMore Flutter Plugin 官网

这是 GroMore Flutter Plugin 的官方网站，用于展示插件功能、吸引开发者使用并提供技术支持。

## 📁 文件结构

```
website/
├── index.html          # 主页面
├── styles.css          # 样式文件
├── script.js           # 交互脚本
└── README.md          # 说明文档
```

## 🚀 快速开始

### 方式一：直接打开

直接在浏览器中打开 `index.html` 文件即可预览。

### 方式二：本地服务器（推荐）

使用本地服务器可以获得更好的预览效果：

#### 使用 Python
```bash
cd website
python -m http.server 8000
```
然后访问 http://localhost:8000

#### 使用 Node.js (http-server)
```bash
cd website
npx http-server -p 8000
```
然后访问 http://localhost:8000

#### 使用 VS Code Live Server 扩展
1. 安装 Live Server 扩展
2. 右键点击 `index.html`
3. 选择 "Open with Live Server"

## 🎨 功能特性

### 设计特点
- ✨ 现代渐变色设计
- 🎭 流畅的动画效果
- 📱 完全响应式布局
- 🚀 优秀的用户体验
- 🎯 清晰的 CTA（行动号召）

### 页面模块
1. **导航栏** - 固定顶部，毛玻璃效果
2. **Hero 区域** - 突出核心价值主张，带有动画效果
3. **功能特性** - 展示 5 种广告形式
4. **核心优势** - 4 大核心优势说明
5. **平台支持** - 支持的广告平台列表
6. **快速开始** - 3 步集成指南
7. **使用示例** - 实际效果展示
8. **技术优势** - 技术特点说明
9. **技术支持** - 多渠道联系方式
10. **CTA 区域** - 引导用户行动
11. **页脚** - 链接导航和版权信息

## 🛠️ 自定义配置

### 修改颜色主题

编辑 `styles.css` 中的 CSS 变量：

```css
:root {
    --primary: #6366f1;        /* 主色调 */
    --secondary: #8b5cf6;      /* 次要色 */
    --accent: #ec4899;         /* 强调色 */
    /* ... 其他颜色 */
}
```

### 添加微信二维码

在 `index.html` 中找到以下部分并替换为实际的二维码图片：

```html
<div class="qr-code">
    <div class="qr-placeholder">
        <!-- 替换为实际二维码 -->
        <img src="path/to/wechat-qr.jpg" alt="微信二维码" />
    </div>
</div>
```

### 添加实际的截图

将 README.md 中提到的截图图片放入相应位置，并在 HTML 中更新图片路径。

## 📊 SEO 优化

网站已包含基础的 SEO 优化：

- ✅ Meta 标签（描述、关键词）
- ✅ 语义化 HTML 标签
- ✅ 适当的标题层级（H1-H4）
- ✅ Alt 属性（图片替代文本）
- ✅ 响应式设计（移动端友好）

### 进一步优化建议

1. **添加 Open Graph 标签**（社交媒体分享优化）
2. **生成 sitemap.xml**
3. **添加 robots.txt**
4. **优化图片**（使用 WebP 格式，添加懒加载）
5. **添加结构化数据**（Schema.org）

## 🌐 部署

### GitHub Pages
```bash
# 将 website 文件夹内容推送到 gh-pages 分支
git subtree push --prefix website origin gh-pages
```

### Netlify / Vercel
1. 连接 GitHub 仓库
2. 设置构建目录为 `website`
3. 一键部署

### 自定义服务器
上传 `website` 文件夹中的所有文件到服务器的 web 根目录。

## 📈 性能优化建议

1. **压缩资源**
   - 压缩 CSS 和 JS 文件
   - 优化图片大小

2. **CDN 加速**
   - 使用 CDN 加载字体和库文件

3. **缓存策略**
   - 设置合适的浏览器缓存头

4. **延迟加载**
   - 为图片添加懒加载
   - 使用 Intersection Observer API

## 🎯 引流策略

### 1. SEO 优化
- 优化关键词：Flutter、广告SDK、GroMore、穿山甲
- 创建博客内容
- 获取外部链接

### 2. 社交媒体推广
- 分享到 Flutter 开发者社区
- 发布到技术论坛（掘金、CSDN、知乎）
- Twitter / X 分享

### 3. GitHub 推广
- 完善 GitHub README
- 添加 Topics 标签
- 参与相关项目讨论

### 4. 内容营销
- 撰写集成教程
- 制作视频教程
- 发布案例研究

## 📞 技术支持

如需帮助或有任何问题：

- 📧 Email: nanli0709@foxmail.com
- 💬 微信: Ayiboz
- 🐛 Issues: [GitHub Issues](https://github.com/nanliSKy/gromore_flutter_plugin/issues)

## 📄 许可证

MIT License - 详见 LICENSE 文件

---

Made with ❤️ by Flutter Community

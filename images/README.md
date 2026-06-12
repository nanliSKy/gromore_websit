# 📸 图片资源文件夹

将官网所需的图片文件放在这个文件夹中。

## 📋 推荐的图片清单

### 必需图片

1. **微信二维码** (`wechat-qr.jpg` 或 `wechat-qr.png`)
   - 尺寸：200x200 像素或更大（正方形）
   - 格式：JPG 或 PNG
   - 用途：技术支持模块展示微信联系方式

### 推荐添加的图片

2. **Logo** (`logo.png`)
   - 尺寸：建议 256x256 像素
   - 格式：PNG（透明背景）
   - 用途：导航栏、页脚

3. **Open Graph 分享图** (`og-image.jpg`)
   - 尺寸：1200x630 像素
   - 格式：JPG
   - 用途：社交媒体分享时的预览图

4. **功能演示截图**
   - `splash-ad-demo.jpg` - 开屏广告效果
   - `reward-ad-demo.jpg` - 激励视频效果
   - `banner-ad-demo.jpg` - Banner 广告效果
   - `feed-ad-demo.jpg` - 信息流广告效果
   - `interstitial-ad-demo.jpg` - 插屏广告效果
   - 尺寸：建议 375x667 像素（手机屏幕比例）
   - 格式：JPG 或 PNG

5. **Favicon** (`favicon.ico`)
   - 尺寸：32x32 或 16x16 像素
   - 格式：ICO
   - 用途：浏览器标签页图标

## 🎨 图片优化建议

### 压缩工具
- [TinyPNG](https://tinypng.com/) - PNG/JPG 压缩
- [Squoosh](https://squoosh.app/) - 在线图片优化
- [ImageOptim](https://imageoptim.com/) - Mac 批量压缩
- [Caesium](https://saerasoft.com/caesium/) - Windows 批量压缩

### 格式建议
- **照片**：使用 JPG（质量 80-90%）
- **图标/Logo**：使用 PNG（透明背景）
- **截图**：使用 PNG 或 JPG
- **现代浏览器**：考虑使用 WebP 格式

### 尺寸建议
- **微信二维码**：200x200px 到 400x400px
- **截图**：不超过 1000px 宽度
- **Banner 图**：1200x400px
- **OG 图**：1200x630px

## 📝 使用方法

### 在 HTML 中引用图片

```html
<!-- 相对路径 -->
<img src="images/wechat-qr.jpg" alt="微信二维码">

<!-- 用于背景图 -->
<div style="background-image: url('images/og-image.jpg');"></div>
```

### 在 CSS 中引用图片

```css
.hero {
    background-image: url('../images/bg-pattern.png');
}

.qr-code img {
    content: url('images/wechat-qr.jpg');
}
```

## 🔗 需要更新的文件

添加图片后，需要在以下文件中更新路径：

1. **index.html**
   - 微信二维码：第 ~300 行左右
   - Demo 截图：功能展示区域
   - OG 图：`<head>` 标签中的 meta

2. **demo.html**
   - 如果需要添加实际广告演示截图

3. **sitemap.xml**
   - 添加图片 URL（如果需要）

## 🎯 微信二维码替换示例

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
<div class="qr-code-container">
    <img src="images/wechat-qr.jpg" alt="微信二维码" class="qr-image">
    <p style="margin-top: 0.5rem; font-size: 0.875rem;">微信号: Ayiboz</p>
</div>
```

并添加 CSS：

```css
.qr-image {
    width: 200px;
    height: 200px;
    border-radius: 1rem;
    object-fit: cover;
}
```

## ⚠️ 注意事项

1. **版权**：确保使用的图片有合法使用权
2. **大小**：单个图片文件不要超过 500KB
3. **命名**：使用英文和连字符，避免空格和中文
4. **格式**：优先使用 JPG（照片）和 PNG（图标）
5. **备份**：保留原始高清图片

## 📊 当前状态

- [ ] 微信二维码
- [ ] Logo
- [ ] Open Graph 分享图
- [ ] 开屏广告演示
- [ ] 激励视频演示
- [ ] Banner 广告演示
- [ ] 信息流广告演示
- [ ] 插屏广告演示
- [ ] Favicon

---

**提示**：如果暂时没有图片，网站会使用占位符正常显示，不影响功能。

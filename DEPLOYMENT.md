# 📦 官网部署指南

本文档提供多种部署方式，帮助你快速将 GroMore Flutter Plugin 官网部署到线上。

## 🚀 快速部署

### 方式一：Netlify（推荐）

**优点：** 免费、快速、支持自动 HTTPS、全球 CDN

#### 步骤：

1. 注册 [Netlify](https://www.netlify.com/) 账号

2. 点击 "New site from Git"

3. 连接你的 GitHub 仓库

4. 配置构建设置：
   - Build command: 留空
   - Publish directory: `website`

5. 点击 "Deploy site"

6. 完成！你的网站将在几分钟内上线

#### 自定义域名：

1. 在 Netlify 控制台进入 "Domain settings"
2. 点击 "Add custom domain"
3. 按照指示配置 DNS 记录

### 方式二：Vercel

**优点：** 部署快速、性能优秀、免费 SSL

#### 步骤：

1. 注册 [Vercel](https://vercel.com/) 账号

2. 安装 Vercel CLI：
   ```bash
   npm i -g vercel
   ```

3. 在 website 目录执行：
   ```bash
   cd website
   vercel
   ```

4. 按照提示完成部署

### 方式三：GitHub Pages

**优点：** 完全免费、与 GitHub 集成

#### 步骤：

1. 在你的仓库创建 `gh-pages` 分支

2. 推送 website 目录内容：
   ```bash
   git subtree push --prefix website origin gh-pages
   ```

3. 在 GitHub 仓库 Settings → Pages 中启用 GitHub Pages

4. 选择 `gh-pages` 分支作为源

5. 访问 `https://<username>.github.io/<repository>/`

### 方式四：自有服务器

#### 使用 Nginx：

1. 安装 Nginx

2. 将 website 目录内容上传到服务器

3. 配置 Nginx：

```nginx
server {
    listen 80;
    server_name your-domain.com;
    root /path/to/website;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }

    # 缓存静态资源
    location ~* \.(css|js|jpg|jpeg|png|gif|ico|svg|woff|woff2|ttf)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }

    # 安全头
    add_header X-Frame-Options "DENY" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-XSS-Protection "1; mode=block" always;
}
```

4. 重启 Nginx：
   ```bash
   sudo systemctl restart nginx
   ```

#### 使用 Apache：

1. 上传文件到 web 根目录

2. 创建 `.htaccess` 文件：

```apache
# 重写规则
<IfModule mod_rewrite.c>
    RewriteEngine On
    RewriteBase /
    RewriteRule ^index\.html$ - [L]
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteRule . /index.html [L]
</IfModule>

# 缓存控制
<IfModule mod_expires.c>
    ExpiresActive On
    ExpiresByType text/css "access plus 1 year"
    ExpiresByType application/javascript "access plus 1 year"
    ExpiresByType image/jpeg "access plus 1 year"
    ExpiresByType image/png "access plus 1 year"
    ExpiresByType image/svg+xml "access plus 1 year"
</IfModule>

# 安全头
<IfModule mod_headers.c>
    Header set X-Frame-Options "DENY"
    Header set X-Content-Type-Options "nosniff"
    Header set X-XSS-Protection "1; mode=block"
</IfModule>
```

## 🔒 配置 HTTPS

### Let's Encrypt（免费）

使用 Certbot 自动配置：

```bash
# 安装 Certbot
sudo apt-get update
sudo apt-get install certbot python3-certbot-nginx

# 获取证书并自动配置
sudo certbot --nginx -d your-domain.com
```

### Cloudflare（推荐）

1. 注册 [Cloudflare](https://www.cloudflare.com/) 账号
2. 添加你的域名
3. 更新域名 DNS 服务器到 Cloudflare
4. 在 SSL/TLS 设置中启用 "Full" 或 "Full (strict)"
5. 自动获得免费 SSL 证书和 CDN 加速

## 🎯 性能优化

### 1. 启用 Gzip 压缩

**Nginx：**
```nginx
gzip on;
gzip_vary on;
gzip_min_length 1024;
gzip_types text/css application/javascript image/svg+xml;
```

**Apache：**
```apache
<IfModule mod_deflate.c>
    AddOutputFilterByType DEFLATE text/css
    AddOutputFilterByType DEFLATE application/javascript
    AddOutputFilterByType DEFLATE image/svg+xml
</IfModule>
```

### 2. 使用 CDN

推荐的 CDN 服务：
- Cloudflare（免费）
- 阿里云 CDN
- 腾讯云 CDN
- AWS CloudFront

### 3. 图片优化

使用工具压缩图片：
- [TinyPNG](https://tinypng.com/)
- [ImageOptim](https://imageoptim.com/)
- [Squoosh](https://squoosh.app/)

## 📊 监控和分析

### Google Analytics

在 `</head>` 标签前添加：

```html
<!-- Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=GA_MEASUREMENT_ID"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'GA_MEASUREMENT_ID');
</script>
```

### 百度统计

在 `</head>` 标签前添加：

```html
<script>
var _hmt = _hmt || [];
(function() {
  var hm = document.createElement("script");
  hm.src = "https://hm.baidu.com/hm.js?YOUR_SITE_ID";
  var s = document.getElementsByTagName("script")[0]; 
  s.parentNode.insertBefore(hm, s);
})();
</script>
```

## 🔍 SEO 优化

### 提交站点地图

创建 `sitemap.xml`：

```xml
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
    <url>
        <loc>https://your-domain.com/</loc>
        <lastmod>2024-01-01</lastmod>
        <priority>1.0</priority>
    </url>
    <url>
        <loc>https://your-domain.com/demo.html</loc>
        <lastmod>2024-01-01</lastmod>
        <priority>0.8</priority>
    </url>
</urlset>
```

提交到：
- [Google Search Console](https://search.google.com/search-console)
- [百度站长平台](https://ziyuan.baidu.com/)
- [Bing Webmaster Tools](https://www.bing.com/webmasters)

### robots.txt

创建 `robots.txt`：

```
User-agent: *
Allow: /
Sitemap: https://your-domain.com/sitemap.xml
```

## 🐛 故障排除

### 问题：页面显示不正常

**解决方案：**
- 检查文件路径是否正确
- 确保所有 CSS 和 JS 文件都已上传
- 清除浏览器缓存

### 问题：HTTPS 证书错误

**解决方案：**
- 检查证书是否过期
- 确保域名配置正确
- 使用 SSL Labs 测试: https://www.ssllabs.com/ssltest/

### 问题：加载速度慢

**解决方案：**
- 启用 CDN
- 压缩图片
- 启用 Gzip
- 使用浏览器缓存

## 📞 获取帮助

如果在部署过程中遇到问题：

- 📧 Email: nanli0709@foxmail.com
- 💬 微信: Ayiboz
- 🐛 提交 Issue: [GitHub Issues](https://github.com/nanliSKy/gromore_flutter_plugin/issues)

---

祝部署顺利！🎉

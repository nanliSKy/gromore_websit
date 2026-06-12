@echo off
chcp 65001 >nul
echo ========================================
echo  GroMore Flutter Plugin 官网检查工具
echo ========================================
echo.

set ERROR_COUNT=0

echo [检查 1/5] 核心文件...
if exist "index.html" (
    echo ✅ index.html 存在
) else (
    echo ❌ index.html 不存在
    set /a ERROR_COUNT+=1
)

if exist "styles.css" (
    echo ✅ styles.css 存在
) else (
    echo ❌ styles.css 不存在
    set /a ERROR_COUNT+=1
)

if exist "script.js" (
    echo ✅ script.js 存在
) else (
    echo ❌ script.js 不存在
    set /a ERROR_COUNT+=1
)

echo.
echo [检查 2/5] 图片文件夹...
if exist "images\" (
    echo ✅ images 文件夹存在
    
    if exist "images\wechat.jpg" (
        echo ✅ 微信二维码图片存在 (images\wechat.jpg)
    ) else (
        echo ⚠️  微信二维码图片不存在 (images\wechat.jpg)
        echo    → 网站会显示占位符，建议添加真实二维码
    )
) else (
    echo ❌ images 文件夹不存在
    set /a ERROR_COUNT+=1
)

echo.
echo [检查 3/5] 文档文件...
if exist "README.md" (
    echo ✅ README.md 存在
) else (
    echo ⚠️  README.md 不存在
)

if exist "FIXES.md" (
    echo ✅ FIXES.md 存在
) else (
    echo ⚠️  FIXES.md 不存在
)

echo.
echo [检查 4/5] 部署配置...
if exist "netlify.toml" (
    echo ✅ netlify.toml 存在
) else (
    echo ⚠️  netlify.toml 不存在
)

if exist "vercel.json" (
    echo ✅ vercel.json 存在
) else (
    echo ⚠️  vercel.json 不存在
)

echo.
echo [检查 5/5] 测试页面...
if exist "test-fixes.html" (
    echo ✅ test-fixes.html 存在
) else (
    echo ⚠️  test-fixes.html 不存在
)

echo.
echo ========================================
echo  检查完成
echo ========================================
echo.

if %ERROR_COUNT% EQU 0 (
    echo ✅ 所有核心文件都存在！
    echo.
    echo 📝 建议：
    echo    1. 添加微信二维码图片到 images\wechat.jpg
    echo    2. 运行 start.bat 启动本地服务器预览
    echo    3. 打开 test-fixes.html 测试修复效果
    echo.
    set /p open_test="是否现在打开测试页面? (Y/N): "
    if /i "!open_test!"=="Y" (
        start test-fixes.html
    )
) else (
    echo ❌ 发现 %ERROR_COUNT% 个错误！
    echo    请检查上述缺失的文件。
)

echo.
pause

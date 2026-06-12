@echo off
echo ========================================
echo  GroMore Flutter Plugin 
echo  GitHub Pages 部署脚本
echo ========================================
echo.

REM 检查是否在 git 仓库中
git rev-parse --git-dir > nul 2>&1
if errorlevel 1 (
    echo [错误] 当前目录不是 Git 仓库！
    echo 请在项目根目录运行此脚本。
    pause
    exit /b 1
)

echo [步骤 1/3] 检查分支状态...
git status

echo.
echo [步骤 2/3] 准备部署到 gh-pages 分支...
echo 这将把 website 目录的内容推送到 gh-pages 分支

set /p confirm="确认部署? (Y/N): "
if /i not "%confirm%"=="Y" (
    echo 部署已取消。
    pause
    exit /b 0
)

echo.
echo [步骤 3/3] 开始部署...
git subtree push --prefix website origin gh-pages

if errorlevel 1 (
    echo.
    echo [错误] 部署失败！
    echo 可能的原因：
    echo 1. 远程仓库没有配置
    echo 2. 没有推送权限
    echo 3. gh-pages 分支冲突
    echo.
    echo 尝试强制推送? (这将覆盖远程 gh-pages 分支)
    set /p force="强制推送? (Y/N): "
    if /i "%force%"=="Y" (
        git push origin `git subtree split --prefix website`:gh-pages --force
    )
) else (
    echo.
    echo ========================================
    echo  部署成功！
    echo ========================================
    echo.
    echo 你的网站将在几分钟后上线
    echo 访问: https://[username].github.io/[repository]/
    echo.
    echo 需要配置 GitHub Pages:
    echo 1. 访问仓库 Settings
    echo 2. 点击 Pages
    echo 3. 选择 gh-pages 分支
    echo 4. 保存设置
    echo.
)

pause

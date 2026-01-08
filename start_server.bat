@echo off

REM 待办事项管理工具 - 启动脚本
REM 这个脚本会使用Python启动一个简单的HTTP服务器

REM 检查Python是否安装
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误：未找到Python。请先安装Python，然后重试。
    echo 或者，您也可以直接在浏览器中打开index.html文件。
    pause
    exit /b 1
)

REM 设置端口号
set PORT=8000

REM 启动HTTP服务器
echo 正在启动HTTP服务器...
echo 请在浏览器中访问 http://localhost:%PORT%

python -m http.server %PORT%

REM 如果服务器意外关闭
if %errorlevel% neq 0 (
    echo 服务器启动失败。
    echo 请尝试直接在浏览器中打开index.html文件。
    pause
    exit /b 1
)
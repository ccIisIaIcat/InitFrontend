@echo off
chcp 65001
echo ===========================================
echo    前端项目初始化脚本
echo ===========================================
echo.

:: 检查是否提供了项目名称
if "%1"=="" (
    echo 错误: 请提供项目名称
    echo 用法: create-frontend-project.bat [项目名称]
    echo 示例: create-frontend-project.bat my-new-frontend
    pause
    exit /b 1
)

set PROJECT_NAME=%1
echo 正在创建前端项目: %PROJECT_NAME%
echo.

:: 创建新项目文件夹（在new-projects目录下）
echo [1/8] 创建项目目录结构...
if not exist "new-projects" mkdir "new-projects"
cd "new-projects"
mkdir "%PROJECT_NAME%"
cd "%PROJECT_NAME%"

mkdir "src"
mkdir "src\components"
mkdir "src\pages"
mkdir "src\API"
mkdir "src\config"
mkdir "src\assets"
mkdir "src\utils"
mkdir "public"

:: 创建package.json
echo [2/8] 创建package.json...
(
echo {
echo   "name": "%PROJECT_NAME%",
echo   "private": true,
echo   "version": "0.0.0",
echo   "type": "module",
echo   "scripts": {
echo     "dev": "vite --port 3000",
echo     "build": "tsc && vite build",
echo     "lint": "eslint . --ext ts,tsx --report-unused-disable-directives --max-warnings 0",
echo     "preview": "vite preview"
echo   },
echo   "dependencies": {
echo     "react": "^18.2.0",
echo     "react-dom": "^18.2.0",
echo     "react-router-dom": "^6.8.1"
echo   },
echo   "devDependencies": {
echo     "@types/react": "^18.2.15",
echo     "@types/react-dom": "^18.2.7",
echo     "@typescript-eslint/eslint-plugin": "^6.0.0",
echo     "@typescript-eslint/parser": "^6.0.0",
echo     "@vitejs/plugin-react": "^4.0.3",
echo     "eslint": "^8.45.0",
echo     "eslint-plugin-react-hooks": "^4.6.0",
echo     "eslint-plugin-react-refresh": "^0.4.3",
echo     "typescript": "^5.0.2",
echo     "vite": "^4.4.5"
echo   }
echo }
) > package.json

:: 创建index.html
echo [3/8] 创建public/index.html...
(
echo ^<!doctype html^>
echo ^<html lang="zh-CN"^>
echo   ^<head^>
echo     ^<meta charset="UTF-8" /^>
echo     ^<link rel="icon" type="image/svg+xml" href="/vite.svg" /^>
echo     ^<meta name="viewport" content="width=device-width, initial-scale=1.0" /^>
echo     ^<title^>%PROJECT_NAME%^</title^>
echo   ^</head^>
echo   ^<body^>
echo     ^<div id="root"^>^</div^>
echo     ^<script type="module" src="/src/main.tsx"^>^</script^>
echo   ^</body^>
echo ^</html^>
) > index.html

:: 创建vite配置
echo [4/8] 创建vite.config.ts...
(
echo import { defineConfig } from 'vite'
echo import react from '@vitejs/plugin-react'
echo.
echo export default defineConfig^({
echo   plugins: [react^(^)],
echo   server: {
echo     port: 3000,
echo     host: true
echo   }
echo }^)
) > vite.config.ts

:: 创建TypeScript配置
echo [5/8] 创建tsconfig.json...
(
echo {
echo   "compilerOptions": {
echo     "target": "ES2020",
echo     "useDefineForClassFields": true,
echo     "lib": ["ES2020", "DOM", "DOM.Iterable"],
echo     "module": "ESNext",
echo     "skipLibCheck": true,
echo     "moduleResolution": "bundler",
echo     "allowImportingTsExtensions": true,
echo     "resolveJsonModule": true,
echo     "isolatedModules": true,
echo     "noEmit": true,
echo     "jsx": "react-jsx",
echo     "strict": true,
echo     "noUnusedLocals": true,
echo     "noUnusedParameters": true,
echo     "noFallthroughCasesInSwitch": true
echo   },
echo   "include": ["src"],
echo   "references": [{ "path": "./tsconfig.node.json" }]
echo }
) > tsconfig.json

:: 创建tsconfig.node.json
echo 创建tsconfig.node.json...
(
echo {
echo   "compilerOptions": {
echo     "composite": true,
echo     "skipLibCheck": true,
echo     "module": "ESNext",
echo     "moduleResolution": "bundler",
echo     "allowSyntheticDefaultImports": true
echo   },
echo   "include": ["vite.config.ts"]
echo }
) > tsconfig.node.json

:: 创建主入口文件
echo [6/8] 创建src/main.tsx...
(
echo import { StrictMode } from 'react'
echo import { createRoot } from 'react-dom/client'
echo import './index.css'
echo import App from './App'
echo.
echo createRoot^(document.getElementById^('root'^)!^).render^(
echo   ^<StrictMode^>
echo     ^<App /^>
echo   ^</StrictMode^>,
echo ^)
) > src\main.tsx

:: 创建App组件
echo [7/8] 创建src/App.tsx...
(
echo import React, { useState } from 'react'
echo import './App.css'
echo.
echo function App^(^) {
echo   const [count, setCount] = useState^(0^)
echo   const [name, setName] = useState^(''^)
echo   const [message, setMessage] = useState^(''^)
echo.
echo   const handleNameSubmit = ^(^) =^> {
echo     if ^(name^) {
echo       setMessage^(`你好, $^{name^}! 欢迎使用这个项目!`^)
echo     }
echo   }
echo.
echo   return (
echo     ^<div className="App"^>
echo       ^<header className="App-header"^>
echo         ^<h1^>🚀 欢迎使用 %PROJECT_NAME%^</h1^>
echo         ^<p^>这是一个全新的React + TypeScript + Vite项目^</p^>
echo         ^<p^>项目运行在端口: ^<strong^>3000^</strong^>^</p^>
echo.
echo         ^<div className="demo-section"^>
echo           ^<h2^>🎯 功能演示^</h2^>
echo.
echo           ^<div className="counter-demo"^>
echo             ^<h3^>计数器演示^</h3^>
echo             ^<p^>当前计数: ^<span className="count"^>{count}^</span^>^</p^>
echo             ^<div className="button-group"^>
echo               ^<button onClick={^(^) =^> setCount^(count - 1^)^} className="btn-decrement"^>
echo                 -1
echo               ^</button^>
echo               ^<button onClick={^(^) =^> setCount^(0^)^} className="btn-reset"^>
echo                 重置
echo               ^</button^>
echo               ^<button onClick={^(^) =^> setCount^(count + 1^)^} className="btn-increment"^>
echo                 +1
echo               ^</button^>
echo             ^</div^>
echo           ^</div^>
echo.
echo           ^<div className="form-demo"^>
echo             ^<h3^>表单演示^</h3^>
echo             ^<div className="input-group"^>
echo               ^<input
echo                 type="text"
echo                 placeholder="请输入你的名字"
echo                 value={name}
echo                 onChange={^(e^) =^> setName^(e.target.value^)^}
echo                 className="name-input"
echo               /^>
echo               ^<button onClick={handleNameSubmit} className="btn-submit"^>
echo                 提交
echo               ^</button^>
echo             ^</div^>
echo             {message ^&^& ^<p className="welcome-message"^>{message}^</p^>}
echo           ^</div^>
echo.
echo           ^<div className="info-demo"^>
echo             ^<h3^>🛠️ 技术栈^</h3^>
echo             ^<ul className="tech-list"^>
echo               ^<li^>⚛️ React 18^</li^>
echo               ^<li^>🔷 TypeScript^</li^>
echo               ^<li^>⚡ Vite^</li^>
echo               ^<li^>🎨 CSS3^</li^>
echo             ^</ul^>
echo           ^</div^>
echo         ^</div^>
echo       ^</header^>
echo     ^</div^>
echo   ^)
echo }
echo.
echo export default App
) > src\App.tsx

:: 创建CSS文件
echo [8/8] 创建样式文件...
(
echo * {
echo   margin: 0;
echo   padding: 0;
echo   box-sizing: border-box;
echo }
echo.
echo body {
echo   margin: 0;
echo   font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Oxygen',
echo     'Ubuntu', 'Cantarell', 'Fira Sans', 'Droid Sans', 'Helvetica Neue',
echo     sans-serif;
echo   -webkit-font-smoothing: antialiased;
echo   -moz-osx-font-smoothing: grayscale;
echo }
) > src\index.css

(
echo .App {
echo   text-align: center;
echo }
echo.
echo .App-header {
echo   background-color: #282c34;
echo   padding: 60px 20px;
echo   color: white;
echo   min-height: 100vh;
echo   display: flex;
echo   flex-direction: column;
echo   align-items: center;
echo   justify-content: center;
echo }
echo.
echo .App-header h1 {
echo   font-size: 2.5rem;
echo   margin-bottom: 1rem;
echo   color: #61dafb;
echo }
echo.
echo .App-header p {
echo   font-size: 1.2rem;
echo   margin-bottom: 1rem;
echo }
echo.
echo .demo-section {
echo   margin-top: 2rem;
echo   padding: 2rem;
echo   background-color: rgba(255, 255, 255, 0.1^);
echo   border-radius: 10px;
echo }
echo.
echo .demo-section h2 {
echo   margin-bottom: 1rem;
echo   color: #61dafb;
echo }
echo.
echo .counter-demo, .form-demo, .info-demo {
echo   margin: 1.5rem 0;
echo   padding: 1.5rem;
echo   background-color: rgba(255, 255, 255, 0.05^);
echo   border-radius: 8px;
echo   border: 1px solid rgba(255, 255, 255, 0.1^);
echo }
echo.
echo .counter-demo h3, .form-demo h3, .info-demo h3 {
echo   margin-bottom: 1rem;
echo   color: #61dafb;
echo   font-size: 1.2rem;
echo }
echo.
echo .count {
echo   font-size: 2rem;
echo   font-weight: bold;
echo   color: #61dafb;
echo   text-shadow: 0 0 10px rgba(97, 218, 251, 0.5^);
echo }
echo.
echo .button-group {
echo   display: flex;
echo   gap: 10px;
echo   justify-content: center;
echo   margin-top: 1rem;
echo }
echo.
echo .button-group button {
echo   padding: 8px 16px;
echo   border: none;
echo   border-radius: 6px;
echo   font-size: 1rem;
echo   font-weight: bold;
echo   cursor: pointer;
echo   transition: all 0.3s ease;
echo   min-width: 60px;
echo }
echo.
echo .btn-increment {
echo   background-color: #4CAF50;
echo   color: white;
echo }
echo.
echo .btn-decrement {
echo   background-color: #f44336;
echo   color: white;
echo }
echo.
echo .btn-reset {
echo   background-color: #ff9800;
echo   color: white;
echo }
echo.
echo .button-group button:hover {
echo   transform: translateY(-2px^);
echo   box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3^);
echo }
echo.
echo .input-group {
echo   display: flex;
echo   gap: 10px;
echo   margin-bottom: 1rem;
echo   align-items: center;
echo   justify-content: center;
echo }
echo.
echo .name-input {
echo   padding: 10px;
echo   border: 2px solid rgba(255, 255, 255, 0.3^);
echo   border-radius: 6px;
echo   background-color: rgba(255, 255, 255, 0.1^);
echo   color: white;
echo   font-size: 1rem;
echo   width: 200px;
echo }
echo.
echo .name-input::placeholder {
echo   color: rgba(255, 255, 255, 0.6^);
echo }
echo.
echo .name-input:focus {
echo   outline: none;
echo   border-color: #61dafb;
echo   box-shadow: 0 0 10px rgba(97, 218, 251, 0.3^);
echo }
echo.
echo .btn-submit {
echo   background-color: #61dafb;
echo   border: none;
echo   color: #282c34;
echo   padding: 10px 20px;
echo   font-size: 1rem;
echo   font-weight: bold;
echo   border-radius: 6px;
echo   cursor: pointer;
echo   transition: all 0.3s ease;
echo }
echo.
echo .btn-submit:hover {
echo   background-color: #21a1c4;
echo   transform: translateY(-2px^);
echo }
echo.
echo .welcome-message {
echo   background-color: rgba(76, 175, 80, 0.2^);
echo   border: 1px solid #4CAF50;
echo   color: #4CAF50;
echo   padding: 10px;
echo   border-radius: 6px;
echo   font-weight: bold;
echo   animation: fadeIn 0.5s ease-in;
echo }
echo.
echo @keyframes fadeIn {
echo   from { opacity: 0; transform: translateY(10px^); }
echo   to { opacity: 1; transform: translateY(0^); }
echo }
echo.
echo .tech-list {
echo   list-style: none;
echo   padding: 0;
echo   display: grid;
echo   grid-template-columns: repeat^(2, 1fr^);
echo   gap: 10px;
echo }
echo.
echo .tech-list li {
echo   background-color: rgba(255, 255, 255, 0.1^);
echo   padding: 8px 12px;
echo   border-radius: 6px;
echo   text-align: center;
echo   font-weight: bold;
echo   transition: all 0.3s ease;
echo }
echo.
echo .tech-list li:hover {
echo   background-color: rgba(255, 255, 255, 0.2^);
echo   transform: scale^(1.05^);
echo }
) > src\App.css

:: 创建基础的配置文件
echo Creating basic config files...
echo export const config = {} > src\config\config.ts

:: 创建一个简单的vite图标文件（可选）
echo ^<!-- Vite SVG --^> > public\vite.svg

echo.
echo ===========================================
echo ✅ 项目 "%PROJECT_NAME%" 创建成功！
echo ===========================================
echo.
echo 📁 项目位置: %PROJECT_NAME%
echo.
echo 下一步操作:
echo 1. cd %PROJECT_NAME%
echo 2. npm install
echo 3. npm run dev
echo.
echo 项目将在 http://localhost:3000 启动
echo ===========================================
echo.

:: 询问是否立即启动开发服务器
set /p START_DEV="是否现在安装依赖并启动开发服务器？(y/n): "
if /i "%START_DEV%"=="y" (
    echo.
    echo 🚀 正在安装依赖并启动开发服务器...
    echo.
    echo [9/9] 安装npm依赖...
    call npm install
    if errorlevel 1 (
        echo.
        echo ❌ npm install 失败！请手动运行：
        echo cd %PROJECT_NAME%
        echo npm install
        echo npm run dev
        pause
        exit /b 1
    )
    echo.
    echo ✅ 依赖安装完成！
    echo Starting development server...
    echo.
    echo 正在打开 http://localhost:3000
    timeout /t 3 /nobreak >nul
    start http://localhost:3000
    echo.
    echo 💡 按 Ctrl+C 停止开发服务器
    echo ===========================================
    call npm run dev
) else (
    echo.
    echo 📝 手动启动步骤:
    echo 1. cd %PROJECT_NAME%
    echo 2. npm install  
    echo 3. npm run dev
    echo.
    pause
)
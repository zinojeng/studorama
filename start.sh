#!/bin/bash

echo "🚀 啟動 Studorama 開發環境..."

# 清理舊的依賴
echo "📦 清理並重新安裝依賴..."
rm -rf node_modules package-lock.json

# 安裝依賴
npm install

# 確保 vite 已安裝
npm install vite@5.4.19 --save-dev

# 啟動開發伺服器
echo "🌐 啟動開發伺服器..."
npx vite --host

echo "✅ 開發伺服器應該在 http://localhost:5173 運行"
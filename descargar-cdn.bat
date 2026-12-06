@echo off
if not exist "www\vendor" mkdir "www\vendor"
curl -fSL "https://cdn.tailwindcss.com" -o "www\vendor\tailwindcss.js"
curl -fSL "https://unpkg.com/react@18/umd/react.production.min.js" -o "www\vendor\react.production.min.js"
curl -fSL "https://unpkg.com/react-dom@18/umd/react-dom.production.min.js" -o "www\vendor\react-dom.production.min.js"
curl -fSL "https://unpkg.com/@babel/standalone/babel.min.js" -o "www\vendor\babel.min.js"
echo Dependencias descargadas en www\vendor\ correctamente.
pause

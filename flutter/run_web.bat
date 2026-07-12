@echo off
echo =====================================================
echo   MIPI Flutter Web - Development Mode
echo =====================================================
echo.
echo [1] Pastikan Laravel sudah berjalan di terminal lain:
echo     php artisan serve --host=0.0.0.0 --port=8000
echo.
echo [2] Menjalankan Flutter Web (CORS dinonaktifkan)...
echo.
flutter run -d chrome --web-browser-flag "--disable-web-security" --web-port 8080
echo.
pause

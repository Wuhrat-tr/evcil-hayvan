@echo off
title GitHub Pages Yayinlama Yardimcisi
echo =================================================================
echo   EVCIL HAYVAN TESTI GITHUB PAGES YAYINLAMA YARDIMCISI
echo =================================================================
echo.
echo Bu arac, testi GitHub'a yuklemenizi kolaylastirir.
echo.
set /p repo_url="Lutfen GitHub Depo (Repository) URL'nizi girin (Orn: https://github.com/selcuker/evcil-hayvan.git): "
if "%repo_url%"=="" goto error

echo.
echo Git deposu hazirlaniyor...
git init 2>nul
git add .
git commit -m "Evcil Hayvan Testi Yayini - Guncelleme" 2>nul

echo.
echo Uzak sunucu baglantisi kuruluyor...
git remote add origin %repo_url% 2>nul
git remote set-url origin %repo_url%
git branch -M main

echo.
echo Dosyalar GitHub'a yukleniyor (giris yapmaniz istenebilir)...
git push -u origin main --force

if %errorlevel% neq 0 goto push_error

echo.
echo =================================================================
echo [OK] YUKLEME BASARILI!
echo =================================================================
echo.
echo Sitenizi aktiflestirmek icin son adimlar:
echo 1. Tarayicinizda GitHub deponuza gidin.
echo 2. Ustteki "Settings" (Ayarlar) sekmesine tiklayin.
echo 3. Sol menudeki "Pages" secenegine tiklayin.
echo 4. "Branch" ayarini "main" (veya master) yapin ve "Save" butonuna basin.
echo.
echo Siteniz birkac dakika icinde yayinda olacaktir!
echo.
pause
exit

:error
echo.
echo [HATA] Gecersiz veya bos bir URL girdiniz.
pause
exit

:push_error
echo.
echo [HATA] Yukleme sirasinda bir sorun olustu.
echo Lutfen GitHub deposunun acik (Public) oldugundan emin olun.
pause
exit

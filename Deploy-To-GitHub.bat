@echo off
title Deploy Portfolio to GitHub Pages
color 0b
echo ========================================================
echo   SAURABH THAKRE PORTFOLIO - GITHUB PAGES DEPLOYMENT
echo ========================================================
echo.
echo Step 1: Initialize Git Repository in this folder...
if not exist .git (
    git init
    git branch -M main
)
echo.
echo Step 2: Adding all portfolio files and certificates...
git add .
git commit -m "Deploy Saurabh Thakre AWS DevOps Portfolio"
echo.
echo ========================================================
echo Step 3: Link your GitHub Repository
echo ========================================================
echo.
echo 1. Go to: https://github.com/new
echo 2. Repository name: saurabh-portfolio (or SaurabhThakre-AWS-Devops.github.io)
echo 3. Keep it Public and click 'Create repository'.
echo.
set /p REPO_URL="Enter your GitHub Repository URL (e.g. https://github.com/SaurabhThakre-AWS-Devops/saurabh-portfolio.git): "

if "%REPO_URL%"=="" (
    echo.
    echo No URL entered. You can run this script again anytime after creating the repository.
    pause
    exit /b
)

git remote remove origin 2>nul
git remote add origin %REPO_URL%
echo.
echo Pushing code to GitHub...
git push -u origin main

echo.
echo ========================================================
echo Step 4: Enable GitHub Pages (Free Hosting)
echo ========================================================
echo 1. Go to your repository on GitHub -> Settings -> Pages.
echo 2. Under 'Build and deployment' -> 'Branch': Select 'main' and '/(root)'.
echo 3. Click 'Save'.
echo.
echo Your portfolio will be live in 60 seconds at:
echo https://SaurabhThakre-AWS-Devops.github.io/saurabh-portfolio/
echo ========================================================
echo.
pause

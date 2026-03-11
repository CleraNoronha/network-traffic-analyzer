@echo off
echo Deploying to GitHub...
where gh
if %errorlevel% neq 0 (echo Install gh cli && pause && exit /b 1)
gh auth status
if %errorlevel% neq 0 (echo Run gh auth login && pause && exit /b 1)
gh repo create network-traffic-analyzer --public --source=. --push
echo Done!
pause

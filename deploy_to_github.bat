@echo off
chcp 65001 >nul

echo Инициализация локального репозитория...
git init
git config --local user.name "KarapuzPupkovich"
git config --local user.email "karapuz.pupkovich@gmail.com"

echo Настройка ветки main...
git branch -M main

echo Настройка удаленного репозитория...
git remote get-url origin >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    git remote set-url origin https://github.com/karapuzpupkovich/ants-project.git
) else (
    git remote add origin https://github.com/karapuzpupkovich/ants-project.git
)

echo Добавление всех материалов проекта...
git add .

echo Создание коммита...
git commit -m "Publish ant project materials and website"
if %ERRORLEVEL% NEQ 0 (
    echo Нет новых изменений для коммита.
)

echo Выгрузка на GitHub...
echo (Возможно, появится окно входа в GitHub — просто авторизуйтесь!)
git push -u origin main

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ===========================================
    echo ✅ ГОТОВО! Все материалы загружены на GitHub!
    echo ✅ Сайт будет опубликован через GitHub Pages после выполнения workflow.
    echo ===========================================
) else (
    echo.
    echo ❌ Произошла ошибка при загрузке. Убедитесь, что вы авторизованы в Git.
)

pause

@echo off
chcp 65001 >nul
cd /d "%~dp0"
set "R=%~dp0Отчет 3 Ерш.txt"
if not exist "Кодировка символов (OEM).txt" echo Нет файла "Кодировка символов (OEM).txt" рядом с этим bat-файлом & pause & exit /b
if not exist "оглавление.txt" echo Нет файла "оглавление.txt" рядом с этим bat-файлом & pause & exit /b
if exist temp rmdir temp /s /q
break>"%R%"
>>"%R%" echo Отчет по лабораторной работе N3, часть 2
>>"%R%" echo Ерш Иван, группа 24ИТ-3
>>"%R%" echo.
>>"%R%" echo ======== Команда PROMPT ========
>>"%R%" echo ^> help prompt
help prompt >>"%R%" 2>&1
>>"%R%" echo ^> prompt Ersh $P $D $T$G
prompt Ersh $P $D $T$G
>>"%R%" echo Вид приглашения после изменения:
>>"%R%" echo Ersh %cd% %date% %time:~0,11%^>
>>"%R%" echo.
>>"%R%" echo ======== Справка по команде DIR ========
>>"%R%" echo ^> help dir
help dir >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Справка по команде CD/CHDIR ========
>>"%R%" echo ^> help cd
help cd >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Справка по команде MKDIR/MD ========
>>"%R%" echo ^> help mkdir
help mkdir >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Создание папки temp и переход в неё ========
>>"%R%" echo ^> mkdir temp
mkdir temp >>"%R%" 2>&1
>>"%R%" echo ^> cd temp
cd temp
>>"%R%" echo ^> dir
dir >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Введенные команды dir, cd, mkdir ========
>>"%R%" echo mkdir temp
>>"%R%" echo cd temp
>>"%R%" echo dir
copy "..\Кодировка символов (OEM).txt" . >nul
copy "..\оглавление.txt" . >nul
>>"%R%" echo.
>>"%R%" echo ======== Справка по команде COPY ========
>>"%R%" echo ^> help copy
help copy >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Справка по команде FIND ========
>>"%R%" echo ^> find /?
find /? >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Справка по команде TYPE ========
>>"%R%" echo ^> help type
help type >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Конвейер type + find ^(строки с OEM^) ========
>>"%R%" echo ^> type "Кодировка символов (OEM).txt" ^| find "OEM"
type "Кодировка символов (OEM).txt" | find "OEM" >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Конвейер type + find ^(строки с DOC, запись в конец файла^) ========
>>"%R%" echo ^> type "оглавление.txt" ^| find /I "DOC" ^>^> "Отчет 3 Ерш.txt"
type "оглавление.txt" | find /I "DOC" >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Справка по команде MOVE ========
>>"%R%" echo ^> help move
help move >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Конвейер dir + find ^(имена с русской буквой "о"^) ========
>>"%R%" echo ^> dir ^| find "о"
dir | find "о" >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Справка по команде ERASE/DEL ========
>>"%R%" echo ^> help del
help del >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Оглавление папки temp ========
>>"%R%" echo ^> dir
dir >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Удаление файлов с буквой "о" в имени ========
>>"%R%" echo ^> del *о*
del *о* >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Справка по команде RENAME/REN ========
>>"%R%" echo ^> help ren
help ren >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Оглавление папки temp ^(после удаления^) ========
>>"%R%" echo ^> dir
dir >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Справка по команде RMDIR/RD ========
>>"%R%" echo ^> help rmdir
help rmdir >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Переход в родительскую папку ========
>>"%R%" echo ^> cd ..
cd ..
>>"%R%" echo ^> cd
cd >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Удаление папки temp ========
>>"%R%" echo ^> rmdir temp /s /q
rmdir temp /s /q >>"%R%" 2>&1
>>"%R%" echo.
>>"%R%" echo ======== Справка по команде CHKDSK ========
>>"%R%" echo ^> help chkdsk
help chkdsk >>"%R%" 2>&1
set "DRV="
set /p DRV=Буква флэшки для chkdsk (например E) или просто Enter, чтобы пропустить: 
>>"%R%" echo.
>>"%R%" echo ======== Проверка флэш-накопителя ========
if defined DRV >>"%R%" echo ^> chkdsk %DRV%:
if defined DRV chkdsk %DRV%: >>"%R%" 2>&1
if not defined DRV >>"%R%" echo (проверка пропущена - допишите команду chkdsk вручную)
prompt $P$G
echo.
echo Готово: "%R%"
notepad "%R%"
pause

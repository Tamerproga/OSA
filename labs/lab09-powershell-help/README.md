# Lab 9: поиск ответов во встроенной справке PowerShell

**Среда:** macOS 27.0.1, PowerShell 7.7.1. Windows и `cmd.exe` не использовались, поэтому часть заданий не выполнена.

**Об использовании ИИ:** команды подсказал ИИ-ассистент, запускал я сам. Ответы взяты из вывода в `evidence/help-session.txt`.

## Вопросы

### Q1. Остановка службы
**Ответ:** не выполнено. В списке команд с глаголом `Stop` на macOS нет командлета для остановки служб.
**Путь:** `Get-Command -Verb Stop` (тупик: есть только `Stop-Computer`, `Stop-Job`, `Stop-Process`, `Stop-Transcript`)

### Q2. Содержимое папки и подпапок
**Ответ:** `Get-ChildItem`, параметр `-Recurse`.
**Путь:** `Get-Command -Noun ChildItem` → `Get-Help Get-ChildItem -Parameter Recurse`

### Q3. Скрытые файлы
**Ответ:** `-Force` показывает скрытые файлы вместе с остальными. Есть и другие способы: `-Hidden` или `-Attributes Hidden` показывают только скрытые.
**Путь:** `Get-Help Get-ChildItem -Parameter Force` → `Get-Help Get-ChildItem -Parameter Hidden` → `Get-Help Get-ChildItem -Parameter Attributes`

### Q4. 20 последних событий журнала System
**Ответ:** не выполнено. `Get-WinEvent` работает с журналами Windows, а работа делалась на macOS.
**Путь:** отсутствует.

### Q5. Шаблоны в `Get-Process -Name`
**Ответ:** да, принимает. Строка справки: `Accept wildcard characters?  true`.
**Путь:** `Get-Help Get-Process -Parameter Name`

### Q6. Что такое `gci`
**Ответ:** алиас `Get-ChildItem`. Другой алиас этой команды на моём компьютере: `dir`.
**Путь:** `Get-Alias gci` → `Get-Alias -Definition Get-ChildItem`

### Q7. Командлеты с существительным `Item`
**Ответ:** 9: `Clear-Item`, `Copy-Item`, `Get-Item`, `Invoke-Item`, `Move-Item`, `New-Item`, `Remove-Item`, `Rename-Item`, `Set-Item`.
**Путь:** `Get-Command -Noun Item -CommandType Cmdlet` (ошибка: эти параметры нельзя использовать вместе) → `Get-Command -Noun Item` → `(Get-Command -Noun Item).Count`

### Q8. `Create` или `New`
**Ответ:** `New`. Список одобренных глаголов показывает `Get-Verb`; глагола `Create` в нём нет.
**Путь:** `Get-Command -Noun Verb` → `Get-Verb`

### Q9. Свойства процесса, связанные с памятью
**Ответ:** `WorkingSet64`, `PrivateMemorySize64`, `VirtualMemorySize64`, `PagedMemorySize64`.
**Путь:** `Get-Process | Get-Member -Name *Memory*, *WorkingSet*`

### Q10. Тип объектов `Get-Service`
**Ответ:** не выполнено. `Get-Service` относится к службам Windows, а работа делалась на macOS.
**Путь:** отсутствует.

### Q11. Операторы сравнения
**Ответ:** раздел `about_Comparison_Operators`; равенство строк с учётом регистра проверяет `-ceq`.
**Путь:** `Get-Help about_Comparison_Operators`

### Q12. Проверка TCP-порта 443
**Ответ:** `Test-Connection example.com -TcpPort 443`. Результат: `True`.
**Путь:** `Get-Command *Connection*` → `Get-Help Test-Connection -Parameter TcpPort`

### Q13. `-WhatIf`
**Ответ:** описывает, что сделала бы команда, но не выполняет её. Объясняется в `about_CommonParameters`.
**Путь:** `Get-Help about_CommonParameters`

### Q14. Запись в CSV без перезаписи
**Ответ:** `Export-Csv`, параметр `-NoClobber`.
**Путь:** `Get-Command -Noun Csv` → `Get-Help Export-Csv -Parameter NoClobber`

### Q15. Политика выполнения
**Ответ:** сейчас `Unrestricted` (на macOS). Меняет её `Set-ExecutionPolicy`; только для своего пользователя: `-Scope CurrentUser`.
**Путь:** `Get-ExecutionPolicy` → `Get-Command -Noun ExecutionPolicy` → `Get-Help Set-ExecutionPolicy -Parameter Scope`

## Сравнение с CMD

Не выполнено: на macOS нет `cmd.exe`.

## Вывод

Сравнить две справочные системы я не могу, потому что CMD не запускал. В PowerShell труднее всего оказалось там, где команда из задания или параметры не подошли. Для Q1 поиск `Get-Command -Verb Stop` не показал командлета для служб: список команд зависит от операционной системы. В Q7 сочетание `-Noun` и `-CommandType` вызвало ошибку о наборе параметров, и из её текста не было ясно, какой параметр убрать. Зато `Get-Help ... -Parameter` давал короткий ответ по одному параметру. Страницы `about_` оказались очень длинными, и нужную строку приходилось искать внутри них.

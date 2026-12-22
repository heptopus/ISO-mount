# ISO-mount

Два маленькі скрипти для Windows, щоб підключати ISO-образ як віртуальний диск і відключати його. Нічого встановлювати не треба: скрипти викликають вбудований Windows PowerShell.

| Файл | Що робить |
|---|---|
| `iso_mount.bat` | монтує ISO-образ і показує, якою літерою він підключився |
| `iso_unmount.bat` | розмонтовує ISO-образ |

## Використання

Перетягніть ISO-файл мишею на потрібний скрипт або вкажіть шлях до образу в командному рядку:

```
iso_mount.bat D:\Images\image.iso
iso_unmount.bat D:\Images\image.iso
```

Після монтування скрипт напише, наприклад, `Готово. Диск підключено як: E:`.

## Вимоги

- Windows 8 або новіша (Windows 10, 11);
- Windows PowerShell з командами `Mount-DiskImage` і `Dismount-DiskImage` (є в Windows за замовчуванням).

Скрипти збережено в UTF-8 з кінцями рядків Windows (CRLF), повідомлення українською.

## Як скачати

На сторінці репозиторію натисніть **Code**, потім **Download ZIP**. Попередня версія: **Commits**, потрібний коміт, **Browse files**, **Download ZIP**.

## Ліцензія

MIT © 2026 Yaroslav V. Mushkaiev, див. [LICENSE](LICENSE).

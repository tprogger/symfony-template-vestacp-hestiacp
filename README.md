# Шаблоны Symfony для VestaCP / HestiaCP

Nginx‑шаблоны для развёртывания Symfony‑приложений в VestaCP или HestiaCP.

## Файлы

- `symfony.tpl` — шаблон без SSL (HTTP)
- `symfony.stpl` — шаблон с SSL (HTTPS)

Оба шаблона:

- направляют все запросы в `index.php` через `try_files`
- пропускают в PHP‑FPM только `index.php`
- возвращают 404 для любых других `*.php`
- задают длительное кэширование статических файлов

## Требования

- Nginx + PHP‑FPM (как настроено в VestaCP/HestiaCP)
- Symfony‑приложение с публичным фронт‑контроллером (`public/index.php`)

## Установка

1. Скопируйте шаблоны в каталог шаблонов панели.
   - VestaCP: `/usr/local/vesta/data/templates/web/nginx/`
   - HestiaCP: `/usr/local/hestia/data/templates/web/nginx/`
2. Примените шаблон к домену в интерфейсе панели.
3. Убедитесь, что корень домена указывает на `.../public`.
   - Пример: `/home/USER/web/DOMAIN/public_html/public`

## Примечания

- В не‑SSL шаблоне флаги Symfony env/debug закомментированы.
- В SSL шаблоне флаги Symfony env/debug включены:
  `SYMFONY_ENV=prod`, `SYMFONY_DEBUG=0`.
- Если ваше Symfony‑приложение не в `public/`, обновите шаблон или
  измените корень домена соответственно.

## Дополнительное усиление безопасности

Раскомментируйте блоки, чтобы запретить доступ к скрытым файлам и
чувствительным конфигам:

```nginx
    location ~ /\.(ht|git) {
        deny all;
    }

    location ~ /(composer\.json|composer\.lock|symfony\.lock|\.env) {
        deny all;
    }
```

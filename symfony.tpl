server {
    listen      %ip%:%proxy_port%;
    server_name %domain_idn% %alias_idn%;
    root        %docroot%;
    index       index.php index.html index.htm;
    access_log  /var/log/%web_system%/domains/%domain%.log combined;
    access_log  /var/log/%web_system%/domains/%domain%.bytes bytes;
    error_log   /var/log/%web_system%/domains/%domain%.error.log error;
    
    # Безопасность - скрываем версию nginx
    server_tokens off;
    
    # Базовые настройки для Symfony
    location / {
        try_files $uri /index.php$is_args$args;
    }
    
    # Обработка PHP файлов
    location ~ ^/index\.php(/|$) {
        fastcgi_pass    %backend_lsnr%;
        fastcgi_split_path_info ^(.+\.php)(/.*)$;
        include         /etc/nginx/fastcgi_params;
        
        # Переопределяем SCRIPT_FILENAME
        fastcgi_param SCRIPT_FILENAME $realpath_root$fastcgi_script_name;
        fastcgi_param DOCUMENT_ROOT $realpath_root;
        
        # Внутренний флаг для Symfony
#        fastcgi_param SYMFONY_ENV prod;
#        fastcgi_param SYMFONY_DEBUG 0;
        
        # Предотвращает время выполнения ограничений для загрузки файлов
        fastcgi_read_timeout 300;
        
        internal;
    }
    
    # Возвращаем 404 для всех других PHP файлов
    location ~ \.php$ {
        return 404;
    }
    
    # Статические файлы
    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2|ttf|eot)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
        try_files $uri =404;
    }
    
#    location ~ /\.(ht|git) {
#        deny all;
#    }
    
#    location ~ /(composer\.json|composer\.lock|symfony\.lock|\.env) {
#        deny all;
#    }
    
    include %home%/%user%/conf/web/%domain%/nginx.conf_*;
}

#!/usr/bin/env bash

set -euo pipefail

NOME="simplicifras"

echo "==> 1/4 Verificando sintaxe PHP"
find src config public -name "*.php" -print0 | xargs -0 -n1 php -l > /dev/null
echo "     OK"

echo "==> 2/4 Instalando dependências (produção)"
composer install --no-dev --optimize-autoloader --no-interaction

echo "==> 3/4 Copiando assets dos módulos públicos para public"

for dir in src/Modules/*/; do
    modulo=$(basename "$dir" | tr '[:upper:]' '[:lower:]')
    for tipo in css js img; do
        if [ -d "${dir}Assets/$tipo" ]; then
            mkdir -p "public/${tipo}/${modulo}"
            cp -r "${dir}Assets/${tipo}/." "public/${tipo}/${modulo}/"
        fi
    done
done

echo "==> 4/4 Empacotando"
mkdir -p dist
rm -f "dist/$NOME.zip"
zip -rq "dist/$NOME.zip" \
    config src templates public database storage vendor \
    composer.json composer.lock \
    -x "*.bak" "storage/logs/*" "storage/uploads/*"

echo "Build concluída: dist/$NOME.zip"
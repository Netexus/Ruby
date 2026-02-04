#!/bin/bash
set -e

echo "--- Iniciando instalación de Ruby y Rails ---"

echo "[1/5] Actualizando paquetes e instalando dependencias..."
sudo apt-get update
sudo apt-get install -y git-core curl zlib1g-dev build-essential libssl-dev libreadline-dev libyaml-dev libsqlite3-dev sqlite3 libxml2-dev libxslt1-dev libcurl4-openssl-dev software-properties-common libffi-dev

echo "[2/5] Instalando rbenv..."
if [ ! -d "$HOME/.rbenv" ]; then
  git clone https://github.com/rbenv/rbenv.git ~/.rbenv
  echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
  echo 'eval "$(rbenv init -)"' >> ~/.bashrc
else
  echo "rbenv ya instalado."
fi

# Cargar rbenv para esta sesión
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init -)"

echo "[3/5] Instalando ruby-build..."
if [ ! -d "$HOME/.rbenv/plugins/ruby-build" ]; then
  git clone https://github.com/rbenv/ruby-build.git ~/.rbenv/plugins/ruby-build
  echo 'export PATH="$HOME/.rbenv/plugins/ruby-build/bin:$PATH"' >> ~/.bashrc
else
  echo "ruby-build ya instalado."
fi

echo "[4/5] Instalando Ruby 3.3.0 (esto puede tardar unos minutos)..."
if ! rbenv versions | grep -q 3.3.0; then
  rbenv install 3.3.0
else
  echo "Ruby 3.3.0 ya instalado."
fi
rbenv global 3.3.0

echo "[5/5] Instalando Rails..."
gem install rails

echo "--- Instalación completada ---"
echo "Por favor, cierra esta terminal y abre una nueva, o ejecuta: source ~/.bashrc"

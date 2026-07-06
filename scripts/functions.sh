#!/usr/bin/env bash

########################################
# Hyprland Helper Functions
########################################

#
# Inicia um programa somente se ele ainda
# não estiver em execução.
#
run() {
    local program="$1"
    shift

    if ! pgrep -x "$program" >/dev/null 2>&1; then
        "$program" "$@" &
    fi
}

#
# Mata um programa caso esteja rodando.
#
stop() {
    local program="$1"

    pkill -x "$program" >/dev/null 2>&1 || true
}

#
# Reinicia um programa.
#
restart() {
    local program="$1"
    shift

    stop "$program"

    "$program" "$@" &
}

#
# Verifica se um programa está em execução.
#
is_running() {
    pgrep -x "$1" >/dev/null 2>&1
}

#
# Envia uma notificação.
#
notify() {
    notify-send "$@"
}

#
# Verifica se um comando existe.
#
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

#
# Cria um diretório caso não exista.
#
ensure_dir() {
    mkdir -p "$1"
}

#
# Gera um log com data e hora.
#
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*"
}

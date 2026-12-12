#!/bin/bash

check_args() {
    if [ "$#" -ne 3 ]; then
        echo "Ошибка: нужно 3 параметра"
        exit 1
    fi
}

check_letters() {
    if ! [[ "$1" =~ ^[a-zA-Z.]+$ ]]; then
        echo "Ошибка: параметр '$1' должен содержать только латинские буквы (и точку)"
        exit 1
    fi
}

check_space() {
    local free=$(df -k / | awk 'NR==2 {print $4}')
    if [ "$free" -lt 1048576 ]; then
        echo "Внимание: свободного места меньше 1 Гб. Останавливаемся!"
        exit 1
    fi
}

generate_base() {
    local base="$1"
    local min_len="$2"
    while [ ${#base} -lt "$min_len" ]; do
        local pos=$((RANDOM % ${#1}))
        base+="${1:$pos:1}"
    done
    echo "$base"
}

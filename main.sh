#!/bin/bash

source ./lib.sh

# 1. Проверки
check_args "$@"
check_letters "$1" 
check_letters "$2" 

FOLDER_LETTERS="$1"
FILE_LETTERS="${2//./}" 
SIZE_MB=$(echo "$3" | tr -dc '0-9') 

if [ "$SIZE_MB" -gt 100 ]; then
    echo "Ошибка: размер файла не должен превышать 100 Мб"
    exit 1
fi

DATE=$(date +%d%m%y)
LOG="log.txt"
touch "$LOG"


START_TIME=$(date +%s)
echo "Время начала: $(date +%H:%M:%S)" | tee -a "$LOG"


for ((i=1; i<=100; i++)); do
    check_space 

    # Генерируем имя папки (минимум 5 букв + _ + дата)
    F_NAME=$(generate_base "$FOLDER_LETTERS" 5)
    FOLDER_PATH="$(pwd)/${F_NAME}_${DATE}"
    
    mkdir -p "$FOLDER_PATH"
    echo "Создана папка: $FOLDER_PATH | Дата: $(date)" >> "$LOG"

    RAND_FILES=$((RANDOM % 10 + 1))

    for ((j=1; j<=RAND_FILES; j++)); do
        # Генерируем имя файла (от 5 до 7 букв) и расширение (от 1 до 3 букв)
        NAME_LEN=$((RANDOM % 3 + 5))
        EXT_LEN=$((RANDOM % 3 + 1))
        
        F_FILE_NAME=$(generate_base "$FILE_LETTERS" "$NAME_LEN")
        F_FILE_EXT=$(generate_base "$FILE_LETTERS" "$EXT_LEN")
        
        FILE_PATH="${FOLDER_PATH}/${F_FILE_NAME}_${DATE}.${F_FILE_EXT}"

        dd if=/dev/zero of="$FILE_PATH" bs=1M count="$SIZE_MB" 2>/dev/null
        
        echo "Файл: $FILE_PATH | Дата: $(date) | Размер: ${SIZE_MB}Mb" >> "$LOG"
    done
done


END_TIME=$(date +%s)
TOTAL_TIME=$((END_TIME - START_TIME))

echo "Время окончания: $(date +%H:%M:%S)" | tee -a "$LOG"
echo "Общее время работы: $TOTAL_TIME секунд" | tee -a "$LOG"

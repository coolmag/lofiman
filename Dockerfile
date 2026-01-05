FROM ubuntu:22.04

# Устанавливаем FFmpeg
RUN apt-get update && \
    apt-get install -y ffmpeg && \
    rm -rf /var/lib/apt/lists/*

# Создаем рабочую папку
WORKDIR /app

# Копируем наши файлы внутрь
COPY . .

# Даем права на запуск скрипта
RUN chmod +x entrypoint.sh

# Запускаем скрипт
CMD ["./entrypoint.sh"]
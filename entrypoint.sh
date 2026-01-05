#!/bin/bash

# Проверяем, есть ли ключ
if [ -z "$YOUTUBE_KEY" ]; then
  echo "Error: YOUTUBE_KEY not set"
  exit 1
fi
echo "Starting Stream..."

# Запускаем бесконечный цикл на случай падения FFmpeg
while true; do
  ffmpeg -re -stream_loop -1 -i 0105.mp4 -stream_loop -1 -i 0105.MP3 \
  -map 0:v -map 1:a \
  -c:v copy -c:a aac -b:a 192k -ar 44100 \
  -f flv "rtmp://a.rtmp.youtube.com/live2/$YOUTUBE_KEY"
  
  echo "Stream crashed/stopped. Restarting in 5 seconds..."
  sleep 5
done

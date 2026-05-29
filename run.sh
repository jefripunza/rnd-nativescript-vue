#!/usr/bin/env bash

# Pastikan environment variable Android SDK & Java 17 ter-export
# export ANDROID_HOME="$HOME/Library/Android/sdk"
# export JAVA_HOME="/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home"
# export PATH="$JAVA_HOME/bin:$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools:$ANDROID_HOME/cmdline-tools/latest/bin"

# Clean sebelum build untuk menghindari error cache
ns clean android --env.uglify=false

while true; do
  echo "Pilih platform untuk dijalankan:"
  echo "1) Android"
  echo "2) iOS"
  printf "Masukkan pilihan (1/2): "
  read pilihan

  if [ "$pilihan" = "1" ]; then
    echo "Menjalankan aplikasi di Android..."
    ns run android --env.uglify=false --env.snapshot=false
    break
  elif [ "$pilihan" = "2" ]; then
    echo "Menjalankan aplikasi di iOS..."
    ns run ios
    break
  else
    echo "Pilihan tidak valid. Silakan pilih 1 atau 2."
    echo ""
  fi
done

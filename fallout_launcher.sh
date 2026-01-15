docker run -it --rm \
  --name fallout_game \
  --net=host \
  --device /dev/snd \
  -e DISPLAY=$DISPLAY \
  -e XAUTHORITY=/root/.authority \
  -e PULSE_SERVER=unix:${XDG_RUNTIME_DIR}/pulse/native \
  -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
  -v /run/user/$(id -u)/gdm/Xauthority:/root/.authority:ro \
  -v ${XDG_RUNTIME_DIR}/pulse/native:${XDG_RUNTIME_DIR}/pulse/native \
  -v ~/.config/pulse/cookie:/root/.config/pulse/cookie \
  -v fallout_data:/root/.wine \
  -w "/root/.wine/drive_c/GOG Games/Fallout" \
  gog-fallout \
  wine falloutw.exe

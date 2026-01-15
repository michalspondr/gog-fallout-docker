#!/bin/bash
xhost +local:docker > /dev/null

docker run -it --rm \
  --name fallout_config \
  --net=host \
  -e DISPLAY=$DISPLAY \
  -e XAUTHORITY=/root/.authority \
  -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
  -v /run/user/$(id -u)/gdm/Xauthority:/root/.authority:ro \
  -v fallout_data:/root/.wine \
  -w "/root/.wine/drive_c/GOG Games/Fallout" \
  gog-fallout \
  wine f1_res_Config.exe

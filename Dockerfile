FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV WINEPREFIX=/root/.wine
ENV WINEARCH=win32

RUN dpkg --add-architecture i386 && \
    apt-get update && \
    apt-get install -y \
    wine \
    wine32 \
    wine64 \
    winetricks \
    cabextract \
    x11-utils \
    libx11-6 libx11-6:i386 \
    libxext6 libxext6:i386 \
    libxrender1 libxrender1:i386 \
    libxxf86vm1 libxxf86vm1:i386 \
    libgl1-mesa-glx libgl1-mesa-glx:i386 \
    libasound2 libasound2:i386 \
    libpulse0 libpulse0:i386 \
    && apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN wine wineboot --init && wineserver -w

COPY setup_fallout_2.1.0.18.exe /root/setup.exe

WORKDIR /root

RUN ln -sf /root/.authority /root/.Xauthority

CMD ["wine", "/root/.wine/drive_c/GOG Games/Fallout/falloutw.exe"]

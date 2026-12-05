FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get & update && apt-get install -y \
        git \
        python3 \
        python3-pip\
        python3-venv \
        build-essentials \
        g++ \
        gawk \
        pk-config \

RUN useradd -m -s /bin/bash sitl
USER sitl
WORKDIR /home/sitl

RUN python3 -m venv /home/sitl/venv
ENV PATH="/home/sitl/venv/bin:$PATH"

RUN pip install --no-cache-dir --upgrade pip setuptools wheel && \
    pip install --no-cache-dir mavproxy pymavlink pexpect future lxml

RUN git clone --depth 1 --recurse-submodules --shallow-submodules https://github.com/ArduPilot/ardupilot.git
WORKDIR /home/sitl/ardupilot

RUN ./waf configure --board sitl && ./waf sub

EXPOSE 14550/udp 14551/udp

CMD ["./Tools/autotest/sim_vehicle.py", "-v", "ArduSub", "--no-rebuild", "--out=udp:host.docker.internal:14550"]
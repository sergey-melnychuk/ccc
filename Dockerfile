FROM ubuntu:24.04

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      cmake g++ make libboost-all-dev \
 && rm -rf /var/lib/apt/lists/*

COPY . /ccc
WORKDIR /ccc/build
RUN cmake .. && cmake --build . -j"$(nproc)"
CMD ["ctest", "--output-on-failure"]

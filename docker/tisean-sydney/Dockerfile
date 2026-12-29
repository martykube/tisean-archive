# The maintained TISEAN (github.com/DynamicsAndNeuralSystems/tisean) at a fixed commit, built
# the way its CI builds it (configure; make; make install) with gcc 14 and gfortran 14 from
# Debian 13 "trixie". Base image and package archive are pinned (snapshot.debian.org), and
# the commit id is checked, so a rebuild gets the same compilers and the same source.
#
#   docker build -t tisean:sydney-da452ca docker/tisean-sydney
#   docker build --build-arg COMMIT=<full sha> -t tisean:sydney-<short> docker/tisean-sydney

FROM debian:trixie-20251208-slim@sha256:e711a7b30ec1261130d0a121050b4ed81d7fb28aeabcf4ea0c7876d4e9f5aca2 AS build
ARG COMMIT=da452cad4f0fb3ea16026e4a8c7f4b7169f3fb27
RUN printf '%s\n' 'deb [check-valid-until=no] http://snapshot.debian.org/archive/debian/20251208T000000Z trixie main' \
      > /etc/apt/sources.list && rm -f /etc/apt/sources.list.d/debian.sources \
 && apt-get update \
 && apt-get install -y --no-install-recommends gcc-14 gfortran-14 make libc6-dev git ca-certificates \
 && rm -rf /var/lib/apt/lists/*
RUN git init -q /src/tisean && cd /src/tisean \
 && git fetch -q --depth 1 https://github.com/DynamicsAndNeuralSystems/tisean.git "$COMMIT" \
 && git checkout -q FETCH_HEAD && test "$(git rev-parse HEAD)" = "$COMMIT"
RUN cd /src/tisean \
 && CC=gcc-14 FC=gfortran-14 CFLAGS='-O2 -static' FFLAGS=-O LDFLAGS=-static ./configure --prefix=/opt/tisean \
 && make && make install \
 && test "$(ls /opt/tisean/bin | wc -l)" -eq 80 \
 && for f in /opt/tisean/bin/*; do if readelf -l "$f" | grep -q INTERP; then echo "not static: $f"; exit 1; fi; done \
 && mkdir -p /opt/tisean/share \
 && cp COPYING /opt/tisean/share/COPYING && echo "$COMMIT" > /opt/tisean/share/commit \
 && (gcc-14 --version | head -1; gfortran-14 --version | head -1) > /opt/tisean/share/compilers

FROM scratch
LABEL org.opencontainers.image.title="TISEAN, maintained version at a fixed commit" \
      org.opencontainers.image.source="https://github.com/DynamicsAndNeuralSystems/tisean" \
      org.opencontainers.image.licenses="GPL-2.0-or-later"
COPY --from=build /opt/tisean/bin/ /bin/
COPY --from=build /opt/tisean/share/ /share/tisean/
ENV PATH=/bin
USER 65534:65534
WORKDIR /work

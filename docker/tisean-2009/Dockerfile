# TISEAN 3.0.1 with the authors' false_nearest patch of 8 March 2009, built
# with the compilers of the day: gcc 4.1 and g77 3.4 from Debian 4.0 "etch",
# the same toolchain as the 2007 build (docker/tisean-2007), and the one the
# authors' own 2007 programs were built with.
#
# The patch was posted on the TISEAN website (false_nearest.patch, kept here
# byte for byte; an Internet Archive copy from October 2009 is identical). It
# changes only false_nearest: the delay was missing from the embedding of
# single-column data (so the output changes whenever -d is not 1), the default
# maximum dimension goes from 5 to 6, and too-short data now stops with an
# error instead of crashing. Everything else is the 2007 build.
#
#   docker build -t tisean:3.0.1-2009 docker/tisean-2009
#   docker run --rm --network none -u "$(id -u):$(id -g)" -v "$PWD":/work \
#       tisean:3.0.1-2009 false_nearest -d5 -M1,6 data.dat

FROM alpine:3.21@sha256:bc21487101ae47172509130ee1092cc273a831968d64b617776d1f69c81e42ab AS fetch
RUN wget -q -O /TISEAN_3.0.1.tar.gz https://www.pks.mpg.de/tisean/TISEAN_3.0.1.tar.gz \
 && echo "cd6662505a2e411218f5d34ccb8bf206a6148b6c79b1cc8e4fa4dc11dfd00534  /TISEAN_3.0.1.tar.gz" | sha256sum -c -
COPY false_nearest.patch /false_nearest.patch
RUN echo "aa0c4ab85e3c2f43ea6ef5c364aeb7421b0919a85bc6be13d76e45bb67e1aeec  /false_nearest.patch" | sha256sum -c -

FROM debian/eol:etch@sha256:9fb6015b4c3f348fdfae6f6e7b22e5bf6f64de9cdcd45ed4c388300c48a47453 AS build
RUN echo 'deb http://archive.debian.org/debian etch main' > /etc/apt/sources.list \
 && apt-get update \
 && apt-get install -y gcc g77 make libc6-dev patch \
 && rm -rf /var/lib/apt/lists/*
COPY --from=fetch /TISEAN_3.0.1.tar.gz /false_nearest.patch /src/
# The patch names the authors' own path (/home/hegger/...), so give it the file.
RUN cd /src && tar xzf TISEAN_3.0.1.tar.gz && cd Tisean_3.0.1 \
 && patch source_c/false_nearest.c < /src/false_nearest.patch \
 && CC=gcc FC=g77 CFLAGS='-O2 -static' FFLAGS=-O LDFLAGS=-static ./configure --prefix=/opt/tisean \
 && mkdir -p /opt/tisean/bin \
 && (make -k || true) && (make -k install || true) \
 && mkdir -p /opt/tisean/share/source \
 && cp COPYING /opt/tisean/share/COPYING \
 && cp /src/TISEAN_3.0.1.tar.gz /src/false_nearest.patch /opt/tisean/share/source/ \
 && ls /opt/tisean/bin | wc -l > /opt/tisean/share/program-count

FROM scratch
LABEL org.opencontainers.image.title="TISEAN 3.0.1 + 2009 false_nearest patch" \
      org.opencontainers.image.description="Historical artifact: TISEAN 3.0.1 with the authors' March 2009 false_nearest patch, built with gcc 4.1 and g77 3.4 (Debian etch)." \
      org.opencontainers.image.licenses="GPL-2.0-or-later"
COPY --from=build /opt/tisean/bin/ /bin/
COPY --from=build /opt/tisean/share/ /share/tisean/
ENV PATH=/bin
USER 65534:65534
WORKDIR /work

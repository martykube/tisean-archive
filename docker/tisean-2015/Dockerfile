# TISEAN as the authors left it in July 2015 (the tag authors-2015 in this
# repository: 3.0.1 plus their collected fixes of April 2015 and the fixes
# through July 2015), built with the compilers of the day: gcc 4.9 and
# gfortran 4.9 from Debian 8 "jessie" (April 2015). g77 was gone by then.
#
# The source is the tag itself, exported by CI before the build:
#   git archive --format=tar.gz -o docker/tisean-2015/authors-2015.tar.gz authors-2015
#   docker build -t tisean:authors-2015 docker/tisean-2015

FROM debian/eol:jessie@sha256:81cc60273fcd009665b917085e8edb4a44af01130e42a9349545bcaaf05236a2 AS build
# The image's libraries come from jessie's security updates, so those are
# needed too. Release files are past their Valid-Until date in the archive.
RUN printf '%s\n' 'deb http://archive.debian.org/debian jessie main' \
      'deb http://archive.debian.org/debian-security jessie/updates main' > /etc/apt/sources.list \
 && apt-get -o Acquire::Check-Valid-Until=false update \
 && apt-get install -y gcc gfortran make libc6-dev \
 && rm -rf /var/lib/apt/lists/*
COPY authors-2015.tar.gz /src/
RUN mkdir /src/tisean && cd /src/tisean && tar xzf ../authors-2015.tar.gz \
 && CC=gcc FC=gfortran CFLAGS='-O2 -static' FFLAGS=-O LDFLAGS=-static ./configure --prefix=/opt/tisean \
 && mkdir -p /opt/tisean/bin \
 && (make -k || true) && (make -k install || true) \
 && mkdir -p /opt/tisean/share/source \
 && cp COPYING /opt/tisean/share/COPYING \
 && cp /src/authors-2015.tar.gz /opt/tisean/share/source/ \
 && ls /opt/tisean/bin | wc -l > /opt/tisean/share/program-count

FROM scratch
LABEL org.opencontainers.image.title="TISEAN, authors' last version (July 2015)" \
      org.opencontainers.image.description="Historical artifact: TISEAN at the tag authors-2015, built with gcc 4.9 and gfortran 4.9 (Debian jessie)." \
      org.opencontainers.image.licenses="GPL-2.0-or-later"
COPY --from=build /opt/tisean/bin/ /bin/
COPY --from=build /opt/tisean/share/ /share/tisean/
ENV PATH=/bin
USER 65534:65534
WORKDIR /work

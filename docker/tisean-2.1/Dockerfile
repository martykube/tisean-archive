# TISEAN 2.1 (November 2000), the version before 3.0, built for checking only.
#
# NOT RELEASED: TISEAN 2.1 is not under the GPL. Its documentation asks for
# the copyright owners' written consent before the programs are included in
# any distribution, and that consent has been asked for but not given. So
# this recipe fetches the release from the authors' website at build time,
# and continuous integration builds and checks it but publishes nothing.
#
# Built for x86-64 with gcc 4.1 and g77 3.4 from Debian 4.0 "etch" (2007).
# The compilers of 2000 (gcc 2.95, Debian 2.2 "potato") made only 32-bit
# programs, and etch was the first Debian release for x86-64. So this is
# 2.1's code with 2007's compilers, not a 2000 build. CI compares it with
# the authors' own 32-bit 2.1 programs, also fetched from their website.
#
#   docker build -t tisean:2.1 docker/tisean-2.1

FROM alpine:3.21@sha256:bc21487101ae47172509130ee1092cc273a831968d64b617776d1f69c81e42ab AS fetch
RUN wget -q -O /TISEAN_2.1.tar.gz https://www.pks.mpg.de/tisean/TISEAN_2.1.tar.gz \
 && echo "0efee627004ee33db71a237016a4fe4bb040fb6e2980185459812425b15689f7  /TISEAN_2.1.tar.gz" | sha256sum -c -

FROM debian/eol:etch@sha256:9fb6015b4c3f348fdfae6f6e7b22e5bf6f64de9cdcd45ed4c388300c48a47453 AS build
RUN echo 'deb http://archive.debian.org/debian etch main' > /etc/apt/sources.list \
 && apt-get update \
 && apt-get install -y gcc g77 make libc6-dev \
 && rm -rf /var/lib/apt/lists/*
COPY --from=fetch /TISEAN_2.1.tar.gz /src/
# 2.1 installs the programs straight into its prefix, so the prefix is bin/
RUN mkdir -p /opt/tisean/bin && cd /src && tar xzf TISEAN_2.1.tar.gz && cd TISEAN_2.1 \
 && CC=gcc FC=g77 CFLAGS='-O2 -static' FFLAGS=-O LDFLAGS=-static ./configure --prefix=/opt/tisean/bin \
 && mkdir -p /opt/tisean/bin \
 && (make -k || true) && (make -k install || true) \
 && ls /opt/tisean/bin | wc -l > /opt/tisean/program-count

FROM scratch
COPY --from=build /opt/tisean/bin/ /bin/
COPY --from=build /opt/tisean/program-count /share/tisean/program-count
ENV PATH=/bin
USER 65534:65534
WORKDIR /work

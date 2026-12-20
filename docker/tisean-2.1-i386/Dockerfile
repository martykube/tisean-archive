# TISEAN 2.1 (November 2000) built as it was in 2000: 32-bit x86 (i386),
# with gcc 2.95 and g77 2.95 from Debian 2.2 "potato" (August 2000), the
# same kind of program as the authors' own 2.1 Linux binaries.
#
# NOT RELEASED: TISEAN 2.1 is not under the GPL; redistributing it needs the
# copyright owners' written consent, which has been asked for but not given.
# The recipe fetches the release from the authors' website at build time,
# and CI builds and checks it but publishes nothing. (See docker/tisean-2.1
# for the x86-64 build.) 32-bit programs run on x86-64 Linux when the kernel
# keeps its 32-bit compatibility, which current distributions do.
#
#   docker build -t tisean:2.1-i386 docker/tisean-2.1-i386

FROM --platform=linux/amd64 alpine:3.21@sha256:bc21487101ae47172509130ee1092cc273a831968d64b617776d1f69c81e42ab AS fetch
RUN wget -q -O /TISEAN_2.1.tar.gz https://www.pks.mpg.de/tisean/TISEAN_2.1.tar.gz \
 && echo "0efee627004ee33db71a237016a4fe4bb040fb6e2980185459812425b15689f7  /TISEAN_2.1.tar.gz" | sha256sum -c -

# Debian 2.2 "potato" for i386, from Debian's archive (apt had no signatures yet)
FROM --platform=linux/386 debian/eol:potato@sha256:3813c6ae87e10aaa60528ad590f52edea91f9f58c50a61eb79411706f77e3b7f AS build
RUN echo 'deb http://archive.debian.org/debian potato main' > /etc/apt/sources.list \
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

FROM --platform=linux/386 scratch
COPY --from=build /opt/tisean/bin/ /bin/
COPY --from=build /opt/tisean/program-count /share/tisean/program-count
ENV PATH=/bin
USER 65534:65534
WORKDIR /work

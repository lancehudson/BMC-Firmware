# Pinned by digest; bump it on purpose.
FROM mcr.microsoft.com/devcontainers/base:ubuntu24.04@sha256:88171bb581e19bbb45db77a16a3a5475e2f9ddce025b044c2e5a69a6a1e24fa1

# hadolint ignore=DL3008
RUN apt-get update && apt-get install -y \
    build-essential \
    subversion \
    git-core \
    libncurses5-dev \
    zlib1g-dev \
    gawk \
    bc \
    cpio \
    file \
    flex \
    quilt \
    libssl-dev \
    xsltproc \
    libxml-parser-perl \
    mercurial \
    bzr \
    ecj \
    cvs \
    unzip \
    zlib1g-dev \
    libncurses-dev \
    u-boot-tools \
    mkbootimg \
    xxd \
    shellcheck \
    && rm -rf /var/lib/apt/ \
    && rm -rf /var/cache/apt/ \
    && wget -q -O /usr/bin/hadolint https://github.com/hadolint/hadolint/releases/download/v2.12.0/hadolint-Linux-x86_64 \
    && echo "56de6d5e5ec427e17b74fa48d51271c7fc0d61244bf5c90e828aab8362d55010  /usr/bin/hadolint" | sha256sum -c - \
    && chmod 755 /usr/bin/hadolint

# Persists command history
ENV HISTFILE=/work/.devcontainer/.bash_history
ENV PROMPT_COMMAND="history -a"

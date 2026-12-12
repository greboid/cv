FROM alpine:3.24.4 AS build

RUN apk add --no-cache curl font-source-sans font-nerd-fonts-symbols

ARG TARGETARCH
RUN arch=$(case "$TARGETARCH" in \
        amd64) echo x86_64;; \
        arm64) echo aarch64;; \
        *) echo "$TARGETARCH";; \
    esac) && \
    curl -fsSL "https://github.com/typst/typst/releases/latest/download/typst-${arch}-unknown-linux-musl.tar.xz" \
    | tar -xJ --strip-components=1 -C /usr/local/bin typst-${arch}-unknown-linux-musl/typst && \
    chmod +x /usr/local/bin/typst

WORKDIR /work
ARG CV_FILE=example.typ
ADD https://raw.githubusercontent.com/greboid/cv/refs/heads/master/template.typ ./
COPY ${CV_FILE} ./

RUN typst compile "${CV_FILE}" cv.pdf

FROM scratch

COPY --from=build /work/cv.pdf /cv.pdf

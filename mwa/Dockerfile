FROM ghcr.io/immich-app/immich-server@sha256:f77527b0defb6cb2a031913d654664096258383d80888cae77c15661b9593907
ARG SOURCE_COMMIT
LABEL org.opencontainers.image.revision=$SOURCE_COMMIT
ENV IMMICH_SOURCE_COMMIT=$SOURCE_COMMIT
COPY server-dist/ /usr/src/app/server/dist/
COPY web-build/ /build/www/

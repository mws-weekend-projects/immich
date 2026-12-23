# MWA server image for Immich 4.0.1

Run `mwa/build-image.sh immich-server:mwa-v4.0.1` from a clean checkout using the Node version in `.nvmrc`, Corepack, Docker and enough free build space. The script installs the frozen workspace dependencies, builds the SDK, server and web assets, and packages those assets on top of the official 4.0.1 server image pinned by digest. The unchanged native addon is copied from that exact image for the build. The resulting image records the Git commit in its revision label and `IMMICH_SOURCE_COMMIT`.

This recipe assumes the server runtime dependencies and native addon are unchanged from the pinned upstream image. If dependency manifests, the lockfile, native code or upstream version change, update and validate the base image or use the full upstream `server/Dockerfile` build instead. Do not deploy a freshly built image without testing the database migration and local features.

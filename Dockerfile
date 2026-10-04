FROM node:26-alpine AS build
RUN apk update && \
    apk add --no-cache openjdk17 maven && \
    npm install -g pnpm@12.18.0
WORKDIR /app
COPY . .
RUN pnpm install --frozen-lockfile
RUN pnpm build-keycloak-theme

FROM scratch
COPY --from=build /app/dist_keycloak/keycloak-theme-for-kc-all-other-versions.jar ./playlist-thing-theme.jar

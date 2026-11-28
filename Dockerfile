FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build

ENV NuGetAudit=false

WORKDIR /src
COPY . .
RUN ./build.sh --backend --runtime linux-musl-x64 --framework net10.0

FROM lscr.io/linuxserver/prowlarr:latest

COPY --from=build /src/_output/net10.0/linux-musl-x64/publish/ /app/prowlarr/bin/

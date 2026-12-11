FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY Directory.Build.props ./
COPY TimePlanner.Core/TimePlanner.Core.csproj TimePlanner.Core/
COPY TimePlanner.Dashboard/TimePlanner.Dashboard.csproj TimePlanner.Dashboard/
RUN dotnet restore TimePlanner.Dashboard/TimePlanner.Dashboard.csproj
COPY TimePlanner.Core/ TimePlanner.Core/
COPY TimePlanner.Dashboard/ TimePlanner.Dashboard/
RUN dotnet publish TimePlanner.Dashboard/TimePlanner.Dashboard.csproj -c Release -o /app --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /app .
RUN mkdir -p /home/app/.aspnet/DataProtection-Keys && chown -R $APP_UID /home/app/.aspnet
USER $APP_UID
EXPOSE 8080
ENTRYPOINT ["dotnet", "TimePlanner.Dashboard.dll"]Get-Item Dockerfile

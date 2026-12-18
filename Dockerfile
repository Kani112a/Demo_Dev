
FROM mcr.microsoft.com/dotnet/framework/aspnet:4.7.2

WORKDIR /inetpub/wwwroot

COPY bin/ ./bin/
COPY DatabaseSchema.sql ./
COPY Home.aspx ./
COPY Login.aspx ./
COPY page1.aspx ./
COPY Profile.aspx ./
COPY StudentList.aspx ./
COPY Web.config ./

RUN powershell -Command "Import-Module WebAdministration; Add-WebConfigurationProperty -PSPath 'IIS:\' -Filter system.webServer/defaultDocument/files -Name '.' -Value @{value='Login.aspx'}"
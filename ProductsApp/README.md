# ProductsApp — Senior Developer Technical Test

## Stack
- ASP.NET Core 8 MVC · C# · SQL Server · OpenWeatherMap API

## Prerequisites
- .NET 8 SDK
- SQL Server (local or Docker)
- OpenWeatherMap free API key

## Setup

### 1. Database
```sql
-- Run SQL/database_setup.sql in SSMS or Azure Data Studio
```

### 2. API Key
Get a free key at https://openweathermap.org/api
Paste it in `appsettings.json` → `WeatherApi:ApiKey`

### 3. Connection String
Update `appsettings.json` → `ConnectionStrings:DefaultConnection`

### 4. Run
```bash
dotnet restore
dotnet run
```
Open: https://localhost:5001

## Features
- Full CRUD for Products via SQL Stored Procedures
- Weather lookup via OpenWeatherMap public API
# COVID-19 Data Analysis (SQL Project)

This project is a SQL analysis on global COVID-19 data.
It uses CovidDeaths and CovidVaccinations datasets to explore infections, deaths, vaccination progress, and global trends.

## 🚀 What This Project Covers
## 1. Data Exploration

Inspecting raw COVID death records

Filtering out invalid rows (null continents, etc.)

## 2. Case vs. Death Analysis

Death percentage per country

Likelihood of dying if infected

Focused queries for specific countries (e.g., India)

## 3. Infection Rate Insights

Countries with highest total cases

Infection percentage based on population

Global comparison across all countries

## 4. Death Count Analysis

Countries with highest total deaths

Death percentage based on population

Continental-level death statistics

## 5. Global Trend Analysis

New cases and deaths per day

Total global cases, deaths, and death percentages

Tracking global pandemic growth over time

## 6. Vaccination Analysis

Joining Deaths + Vaccinations dataset

Rolling count of people vaccinated

Percentage of population vaccinated

Comparing vaccination speed across countries

## 7. CTE and Temp Table Usage

WITH CTE (PopvsVac) for population vs. vaccination trend

Temporary table storing rolling vaccination metrics

Clean structured queries suitable for BI tools

## 8. Views Created for Reporting

Useful for dashboards (Power BI / Tableau / Looker):

PercentagePopulationVaccinated

HighestInfectRateView

CountriesWithHigestDeathView

ContinentsWithHighDeathView

Each view aggregates insights in a reusable way.

# 🗂️ Project Purpose

To practice:

Real-world SQL querying

Joins, window functions, aggregates

CTEs, temp tables, views

Analytical thinking with structured datasets

And to create BI-friendly datasets for dashboards.

# 🛠️ Tech Stack

SQL Server

Window Functions

CTEs

Temp Tables

Views

# 📁 File Included
Covid SQL Project.sql

Full SQL script containing:

Data exploration

All analysis queries

Window function calculations

CTE

Temp table creation

Four final views

# How to Use

Import CovidDeaths and CovidVaccinations tables into your SQL Server database.

Run the script in order (top → down).

The final views will be available for your dashboards or further analysis.


Run the script in order (top → down).

The final views will be available for your dashboards or further analysis.

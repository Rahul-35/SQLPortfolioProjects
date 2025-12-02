-- read the data
select * from PortfolioProject1..CovidDeaths
where continent is not null

select location, date, total_cases, new_cases, total_deaths, population
from PortfolioProject1..CovidDeaths
order by 1,2

-- total cases vs total deaths
-- it gives a likelihood of dying when infected by covid

select location, date, total_cases, total_deaths, (total_deaths/total_cases)*100 as DeathPercentage
from PortfolioProject1..CovidDeaths
where location like '%india'
order by 1,2

-- looking at total cases vs population

select location, date, total_cases, population, (total_cases/population)*100 as casesPercentage
from PortfolioProject1..CovidDeaths
where location like '%india'
order by 1,2


-- country with highest infection rates

select location , population, max(total_cases) as max_cases, max((total_cases)/(population))*100 as totalCasePercentage
from PortfolioProject1..CovidDeaths
--where location like '%india'
group by location, population
order by totalCasePercentage desc

-- countries with highest death count per population

select location, max(cast(total_deaths as int)) as max_death, max((cast(total_deaths as int))/(population))*100 as deathpercentage
from PortfolioProject1..CovidDeaths
where continent is not null
group by location
order by max_death desc

-- continents with highest death count per population

select location, max(cast(total_deaths as int)) as max_death, max((cast(total_deaths as int))/(population))*100 as deathpercentage
from PortfolioProject1..CovidDeaths
where continent is null
group by location
order by max_death desc


-- GLOBAL Numbers per day 
select date, sum(new_cases) as total_new_cases, sum(CAST(new_deaths as int)) as total_new_deaths, sum(CAST(new_deaths as int))/sum(new_cases)*100 as new_death_percentage
from PortfolioProject1..CovidDeaths
where continent is not null
group by date
order by 1,2

-- GLOBAL Numbers total
select sum(new_cases) as total_new_cases, sum(CAST(new_deaths as int)) as total_new_deaths, sum(CAST(new_deaths as int))/sum(new_cases)*100 as new_death_percentage
from PortfolioProject1..CovidDeaths
where continent is not null
--group by date
order by 1,2

--alter table PortfolioProject1..Covidvac
--drop column date
select * from PortfolioProject1..CovidVaccinations

--alter table PortfolioProject1..Covidvac
--add vacdate datetime

--update PortfolioProject1..Covidvac
--set PortfolioProject1..Covidvac.vacdate = PortfolioProject1..CovidDeaths.date
--from PortfolioProject1..Covidvac
--join PortfolioProject1..CovidDeaths on PortfolioProject1..Covidvac.location = PortfolioProject1..CovidDeaths.location

-- looking at total population vs vacination

select de.continent, de.location, de.date, de.population, vc.new_vaccinations,
sum( convert(int,vc.new_vaccinations)) over (partition by de.location order by de.location, de.date) as  rollingpeoplevaccinated
-- max(rollingpeoplevaccinated)/de.population as ratio
from PortfolioProject1..CovidDeaths de
join PortfolioProject1..CovidVaccinations vc
on de.location = vc.location and de.date = vc.date
where de.continent is not null
order by 2,3


--- CTE

with PopvsVac (Continent, Location, Date, Population, rollingpeoplevaccinated, new_vaccinations)
as 
(
select de.continent, de.location, de.date, de.population, vc.new_vaccinations,
sum( convert(int,vc.new_vaccinations)) over (partition by de.location order by de.location, de.date) as  rollingpeoplevaccinated
-- max(rollingpeoplevaccinated)/de.population as ratio
from PortfolioProject1..CovidDeaths de
join PortfolioProject1..CovidVaccinations vc
on de.location = vc.location and de.date = vc.date
where de.continent is not null
--order by 2,3
)

select * , (rollingpeoplevaccinated/Population)*100 as rollingnumbers
from PopvsVac

-- temp table

drop table if exists #percentagepeoplevaccinatedtemptablenew
create table #percentagepeoplevaccinatedtemptablenew
(
Continent nvarchar(255),
location nvarchar(255),
date datetime,
population numeric,
new_vaccinations numeric,
rollingpeoplevaccinated numeric
)

insert into #percentagepeoplevaccinatedtemptablenew
select de.continent, de.location, de.date, de.population, vc.new_vaccinations,
sum( convert(int,vc.new_vaccinations)) over (partition by de.location order by de.location, de.date) as  rollingpeoplevaccinated
-- max(rollingpeoplevaccinated)/de.population as ratio
from PortfolioProject1..CovidDeaths de
join PortfolioProject1..CovidVaccinations vc
on de.location = vc.location and de.date = vc.date
-- where de.continent is not null
--order by 2,3

select *,(rollingpeoplevaccinated/population)*100 from #percentagepeoplevaccinatedtemptablenew


-- Create View for storing data for later visual

create view PercentagePopulationVaccinated as
select de.continent, de.location, de.date, de.population, vc.new_vaccinations,
sum( convert(int,vc.new_vaccinations)) over (partition by de.location order by de.location, de.date) as  rollingpeoplevaccinated
-- max(rollingpeoplevaccinated)/de.population as ratio
from PortfolioProject1..CovidDeaths de
join PortfolioProject1..CovidVaccinations vc
on de.location = vc.location and de.date = vc.date
where de.continent is not null
--order by 2,3

--creating view for country with highest infection rates

create view HighestInfectRateView as
select location , population, max(total_cases) as max_cases, max((total_cases)/(population))*100 as totalCasePercentage
from PortfolioProject1..CovidDeaths
--where location like '%india'
group by location, population
--order by totalCasePercentage desc

--creating view for countries with highest death count per population

create view CountriesWithHigestDeathView as 
select location, max(cast(total_deaths as int)) as max_death, max((cast(total_deaths as int))/(population))*100 as deathpercentage
from PortfolioProject1..CovidDeaths
where continent is not null
group by location
--order by max_death desc

--creating view for continents with highest death count per population


create view ContinentsWithHighDeathView as
select location, max(cast(total_deaths as int)) as max_death, max((cast(total_deaths as int))/(population))*100 as deathpercentage
from PortfolioProject1..CovidDeaths
where continent is null
group by location
--order by max_death desc
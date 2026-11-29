# OSU Football Database and Analytics Project

## Team Pokes - IEM 4723

### Team Members
- Nik Rhodes
- Luke Diener
- Bryce Haley

## Project Overview

An interactive football analytics dashboard for
Oklahoma State University using historical
college football data.

## System Architecture

Browser -> Streamlit -> MySQL and Redis

- Streamlit: Interactive dashboard
- MySQL: Relational database
- Redis: Query caching
- Docker Compose: Container orchestration
- Jupyter: Original data collection and analysis

## Installation

1. Install and start Docker Desktop.
2. Clone this repository.
3. Open a terminal in the repository folder.
4. Copy .env.example to .env.
5. Set MYSQL_ROOT_PASSWORD in .env.
6. Run:

   docker compose up --build -d streamlit

7. Open http://localhost:8502

No separate Python installation or API key
is required to use the dashboard.

## Port Conflicts

If port 8502 is occupied, add the following
line to your local .env file:

STREAMLIT_PORT=8503

Run Docker Compose again and open
http://localhost:8503.

MySQL and Redis communicate internally through
Docker and do not require exposed host ports.

## Database Initialization

MySQL automatically imports database/database.sql
when a new database volume is created.

The repository also includes four CSV files:

- data/teams.csv
- data/players.csv
- data/games.csv
- data/player_stats.csv

The SQL export is the automatic initialization
source. CSV files provide accessible copies
of the historical dataset.

## Dashboard Features

- Interactive season selection
- Wins, losses and scoring metrics
- Scoring by opponent
- Player statistics and rankings
- Historical performance trends
- Database table explorer
- CSV downloads
- Redis query caching
- Cache refresh controls

Player statistics availability varies by season.

## Original Jupyter Notebooks

The original notebooks are preserved in notebooks/.

To launch Jupyter:

docker compose up --build -d jupyter
docker compose logs jupyter

Open http://localhost:8892 and use the token
provided in the logs.

API credentials are only required for refreshing
data from CollegeFootballData.

## Data Source

https://collegefootballdata.com/

## Security and Portability

- No machine-specific absolute paths
- Environment-based database credentials
- Private .env file excluded from GitHub
- Committed historical data
- Automatic database initialization

## Shutdown

docker compose down

This stops the containers while preserving
the database volume.

## Expanded Data Coverage

The dashboard includes Oklahoma State football game
results and offensive player statistics for the
2022–2026 seasons, as available from CollegeFootballData.

Player statistics include:
- Passing yards
- Rushing yards
- Receiving yards
- Combined passing, rushing, and receiving touchdowns

The repository contains CSV data files and a MySQL
database seed. MySQL automatically loads the database
seed when initialized with a new Docker volume.

No API key is required to launch or use the dashboard.

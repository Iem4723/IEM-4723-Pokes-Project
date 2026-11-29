# OSU Football Database and Analytics Project

## Team Pokes - IEM 4723

### Team Members
- Nik Rhodes
- Luke Diener
- Bryce Haley

## Project Overview
This project develops a relational database and
analytics system for Oklahoma State University
football using historical college football data.

## Technologies Used
- Python 3.9
- Jupyter Notebook
- MySQL 8.4
- Docker and Docker Compose
- Pandas
- Matplotlib
- CollegeFootballData API

## Database Tables
- teams
- players
- games
- player_stats

## Repository Contents
- notebooks/: Original and final Jupyter notebooks
- database/: MySQL database export
- documentation/: Project documentation
- requirements.txt: Python dependencies
- docker-compose.yml: Application configuration
- Dockerfile: Python and Jupyter environment
- .env.example: Environment configuration template

## Installation and Setup

1. Install and start Docker Desktop.
2. Clone this GitHub repository.
3. Open Terminal in the project directory.
4. Run: cp .env.example .env
5. Edit .env and set your own MySQL root password.
6. Run: docker compose up --build -d
7. Run: docker compose logs jupyter
8. Open http://localhost:8892/tree
9. Enter the Jupyter token from the logs.
10. Open notebooks/OSU_Football_Final.ipynb.
11. Run the database connection cell.

The database is automatically initialized from
the included SQL export on first startup.

## Verified Database Records
- Teams: 30
- Players: 129
- Games: 63
- Player statistics: 138
- Total records: 360

## Verified Analytics
- Points scored by opponent in 2022
- Season performance summary
- Wins by season
- Season-specific game results

Run the analysis cells individually after connecting
to MySQL. Do not use Run All unless intentionally
rebuilding or refreshing the data.

## Data Source
https://collegefootballdata.com/

API credentials are required only for refreshing
data from the external API. API imports have not
been fully retested in the replicated environment.

## Security
Personal passwords and API keys should not be
committed to GitHub. The .env file is excluded.

## Shutdown
Run: docker compose down

This stops the services while preserving the
database volume.

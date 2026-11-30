import os
import json
import pandas as pd
import streamlit as st
import mysql.connector
import redis

st.set_page_config(
    page_title="OSU Football Analytics",
    page_icon="🏈",
    layout="wide"
)

cache = redis.Redis(
    host="redis", port=6379,
    decode_responses=True,
    socket_timeout=3
)

def query(sql, params=()):
    key = "osu:" + sql + str(params)
    try:
        cached = cache.get(key)
        if cached:
            return pd.DataFrame(json.loads(cached))
    except redis.RedisError:
        pass

    conn = mysql.connector.connect(
        host="mysql",
        port=3306,
        user="root",
        password=os.environ["MYSQL_ROOT_PASSWORD"],
        database="osu_football"
    )
    try:
        cursor = conn.cursor(dictionary=True)
        cursor.execute(sql, params)
        rows = cursor.fetchall()
        df = pd.DataFrame(rows)
    finally:
        conn.close()

    try:
        cache.setex(
            key, 300,
            df.to_json(orient="records", date_format="iso")
        )
    except redis.RedisError:
        pass
    return df

st.title("🏈 Oklahoma State Football Analytics")
st.caption("Team Pokes | IEM 4723")

st.sidebar.header("Dashboard Controls")

try:
    cache.ping()
    st.sidebar.success("Redis connected")
except redis.RedisError:
    st.sidebar.warning("Redis unavailable")

if st.sidebar.button("Refresh cached data"):
    try:
        for key in cache.scan_iter("osu:*"):
            cache.delete(key)
    except redis.RedisError:
        pass
    st.rerun()

games = query("""
SELECT g.game_id, g.season, g.game_date,
       h.team_name AS home_team,
       a.team_name AS away_team,
       g.home_score, g.away_score
FROM games g
JOIN teams h ON g.home_team_id = h.team_id
JOIN teams a ON g.away_team_id = a.team_id
WHERE h.team_name = 'Oklahoma State'
   OR a.team_name = 'Oklahoma State'
ORDER BY g.game_date
""")

if games.empty:
    st.warning("No games found.")
    st.stop()

st.sidebar.success("MySQL connected")

games = games.dropna(
    subset=["home_score", "away_score"]
).copy()

if games.empty:
    st.warning("No completed games found.")
    st.stop()

home = games["home_team"] == "Oklahoma State"

games["Opponent"] = games["away_team"].where(
    home, games["home_team"]
)
games["OSU Points"] = games["home_score"].where(
    home, games["away_score"]
)
games["Opponent Points"] = games["away_score"].where(
    home, games["home_score"]
)
games["Win"] = (
    games["OSU Points"] > games["Opponent Points"]
)
games["Loss"] = (
    games["OSU Points"] < games["Opponent Points"]
)

season = st.sidebar.selectbox(
    "Select Season",
    sorted(games["season"].unique(), reverse=True)
)

selected = games[games["season"] == season].copy()

a, b, c, d = st.columns(4)
a.metric("Games", len(selected))
b.metric("Wins", int(selected["Win"].sum()))
c.metric("Losses", int(selected["Loss"].sum()))
d.metric(
    "Average Points",
    round(selected["OSU Points"].mean(), 1)
)

tab1, tab2, tab3, tab4 = st.tabs([
    "Season Analytics",
    "Player Statistics",
    "Historical Trends",
    "Database Explorer"
])

with tab1:
    st.subheader(f"{season} Scoring by Opponent")
    st.bar_chart(
        selected.set_index("Opponent")[
            ["OSU Points", "Opponent Points"]
        ],
        color=["#FE5C00", "#777777"],
        stack=False,
        horizontal=True,
        x_label="Points",
        y_label="Opponent"
    )

    st.subheader("Game Results")
    st.dataframe(
        selected[[
            "game_date", "Opponent",
            "OSU Points", "Opponent Points", "Win"
        ]],
        use_container_width=True
    )

    st.download_button(
        "Download Season Results",
        selected.to_csv(index=False),
        file_name=f"osu_{season}_games.csv",
        mime="text/csv"
    )

with tab2:
    st.subheader(f"{season} Player Statistics")

    players = query("""
    SELECT p.player_name, p.position,
           SUM(s.passing_yards) AS passing_yards,
           SUM(s.rushing_yards) AS rushing_yards,
           SUM(s.receiving_yards) AS receiving_yards,
           SUM(s.touchdowns) AS touchdowns
    FROM player_stats s
    JOIN players p ON s.player_id = p.player_id
    JOIN teams t ON p.team_id = t.team_id
    JOIN games g ON s.game_id = g.game_id
    WHERE g.season = %s
      AND t.team_name = 'Oklahoma State'
    GROUP BY p.player_id, p.player_name, p.position
    """, (int(season),))

    if players.empty:
        st.info("No player statistics available for this season.")
    else:
        metric = st.selectbox(
            "Select Player Statistic",
            ["passing_yards", "rushing_yards",
             "receiving_yards", "touchdowns"]
        )

        players[metric] = pd.to_numeric(players[metric])
        ranked = players.sort_values(metric, ascending=False)

        top10 = ranked.head(10).copy()
        metric_label = metric.replace("_", " ").title()

        st.vega_lite_chart(
            top10,
            {
                "mark": {"type": "bar", "color": "#FE5C00"},
                "encoding": {
                    "y": {
                        "field": "player_name",
                        "type": "nominal",
                        "sort": "-x",
                        "title": "Player"
                    },
                    "x": {
                        "field": metric,
                        "type": "quantitative",
                        "title": metric_label
                    },
                    "tooltip": [
                        {"field": "player_name", "type": "nominal", "title": "Player"},
                        {"field": "position", "type": "nominal", "title": "Position"},
                        {"field": metric, "type": "quantitative", "title": metric_label}
                    ]
                }
            },
            use_container_width=True
        )

        st.dataframe(ranked, use_container_width=True)

        st.download_button(
            "Download Player Statistics",
            ranked.to_csv(index=False),
            file_name=f"osu_{season}_players.csv",
            mime="text/csv"
        )

with tab3:
    st.subheader("Historical Season Performance")

    history = games.groupby("season").agg(
        Games=("game_id", "count"),
        Wins=("Win", "sum"),
        Losses=("Loss", "sum"),
        Average_Points=("OSU Points", "mean")
    )

    st.bar_chart(
        history[["Wins", "Losses"]],
        color=["#FE5C00", "#777777"]
    )
    st.line_chart(history["Average_Points"])
    st.dataframe(history)

with tab4:
    st.subheader("Relational Database Explorer")

    table = st.selectbox(
        "Select Database Table",
        ["teams", "players", "games", "player_stats"]
    )

    records = query("SELECT * FROM " + table)

    st.metric("Total Records", len(records))
    st.dataframe(records, use_container_width=True)

    st.download_button(
        "Download Table as CSV",
        records.to_csv(index=False),
        file_name=table + ".csv",
        mime="text/csv"
    )

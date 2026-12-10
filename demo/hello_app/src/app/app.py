import os

import streamlit as st
from databricks import sql
from databricks.sdk.core import Config

TABLE = f"`{os.environ['CATALOG']}`.`{os.environ['SCHEMA']}`.daily_trips"


@st.cache_data(ttl=600)
def load_daily_trips():
    # Config picks up the app's service principal credentials
    cfg = Config()
    with sql.connect(
        server_hostname=cfg.host,
        http_path=f"/sql/1.0/warehouses/{os.environ['DATABRICKS_WAREHOUSE_ID']}",
        credentials_provider=lambda: cfg.authenticate,
    ) as connection, connection.cursor() as cursor:
        cursor.execute(f"SELECT * FROM {TABLE} ORDER BY pickup_date")
        return cursor.fetchall_arrow().to_pandas()


st.title("Hello, Databricks Apps! 👋")
st.caption(f"NYC taxi trips per day, from {TABLE}")

try:
    df = load_daily_trips()
except Exception as e:
    st.error("Could not read the table. Has the pipeline run?")
    st.exception(e)
    st.stop()

if df.empty:
    st.info("The table is empty. Run the pipeline first.")
    st.stop()

trips, fare, days = st.columns(3)
trips.metric("Trips", f"{df['trips'].sum():,}")
fare.metric("Total fare", f"${df['total_fare'].sum():,.0f}")
days.metric("Days", len(df))

st.bar_chart(df, x="pickup_date", y="trips")
st.dataframe(df, hide_index=True)

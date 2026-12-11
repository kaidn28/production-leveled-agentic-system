from langgraph.checkpoint.postgres import PostgresSaver
from psycopg import Connection
from psycopg.rows import dict_row
from app.config import settings

def _create_checkpointer():
    conn = Connection.connect(f"{settings.DB_AI_URI}?options=-csearch_path%3D{settings.DB_CHECKPOINT_SCHEMA}")
    # pool = ConnectionPool(, open=False, kwargs={"autocommit": True, "row_factory": dict_row})
    return PostgresSaver(conn=conn)
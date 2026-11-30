import duckdb
con = duckdb.connect("northwind_dw.duckdb")

print(con.execute("SHOW SCHEMAS").fetchall())
print(con.execute("SHOW TABLES FROM raw").fetchall())
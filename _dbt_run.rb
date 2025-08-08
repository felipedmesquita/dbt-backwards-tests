# Minimal smoke runner for dbt using rails runner
conn = ActiveRecord::Base.connection

conn.execute <<~SQL
  CREATE TABLE public.users (name text);
  INSERT INTO public.users (name) VALUES ('Alice'), ('Bob'), ('Carlos');
SQL

Dbt.run
puts "\nnow the incremental build:\n\n"
Dbt.run

<% build_as :incremental, unique_by: "name" %>
SELECT name, length(name) AS name_len, 'true'::text AS incremental
FROM <%= ref('users_view') %>

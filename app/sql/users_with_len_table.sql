<% build_as :table %>
SELECT name, length(name) AS name_len
FROM <%= ref('users_view') %>

<% build_as :view %>
SELECT name
FROM <%= source('users') %>

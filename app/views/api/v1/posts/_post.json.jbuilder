json.id post.id
json.title post.title
json.body post.body
json.created_at post.created_at
json.updated_at post.updated_at
json.user do
  json.id post.user.id
  json.full_name post.user.full_name
end

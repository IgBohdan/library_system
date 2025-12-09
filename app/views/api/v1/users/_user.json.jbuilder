json.id user.id
json.full_name user.full_name
json.email user.email
json.created_at user.created_at
json.updated_at user.updated_at
json.posts user.posts.map { |post| { id: post.id, title: post.title } }

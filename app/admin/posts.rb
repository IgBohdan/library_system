ActiveAdmin.register Post do
  permit_params :title, :body, :user_id

  index do
    selectable_column
    id_column
    column :title
    column :body
    column :user
    column :created_at
    actions
  end

  filter :title
  filter :body
  filter :user
  filter :created_at

  form do |f|
    f.inputs do
      f.input :title
      f.input :body
      f.input :user
    end
    f.actions
  end
end

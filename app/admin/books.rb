ActiveAdmin.register Book do
  permit_params :title, :year, :author_id

  index do
    selectable_column
    id_column
    column :title
    column :year
    column :author
    column :created_at
    actions
  end

  filter :title
  filter :year
  filter :author
  filter :created_at

  form do |f|
    f.inputs do
      f.input :title
      f.input :year
      f.input :author
    end
    f.actions
  end
end

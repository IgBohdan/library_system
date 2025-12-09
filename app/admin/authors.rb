ActiveAdmin.register Author do
  permit_params :name, :birth_year

  index do
    selectable_column
    id_column
    column :name
    column :birth_year
    column :created_at
    actions
  end

  filter :name
  filter :birth_year
  filter :created_at

  form do |f|
    f.inputs do
      f.input :name
      f.input :birth_year
    end
    f.actions
  end
end

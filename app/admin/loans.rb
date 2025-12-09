ActiveAdmin.register Loan do
  permit_params :user_id, :book_id, :loan_date, :return_date

  index do
    selectable_column
    id_column
    column :user
    column :book
    column :loan_date
    column :return_date
    column :created_at
    actions
  end

  filter :user
  filter :book
  filter :loan_date
  filter :return_date
  filter :created_at

  form do |f|
    f.inputs do
      f.input :user
      f.input :book
      f.input :loan_date
      f.input :return_date
    end
    f.actions
  end
end

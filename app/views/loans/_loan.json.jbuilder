json.extract! loan, :id, :user_id, :book_id, :loan_date, :return_date, :created_at, :updated_at
json.url loan_url(loan, format: :json)

# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Clear existing data
Loan.destroy_all
Book.destroy_all
Post.destroy_all
User.destroy_all
Author.destroy_all

# Create Authors
author1 = Author.create(name: "Taras Shevchenko", birth_year: 1814)
author2 = Author.create(name: "J. K. Rowling", birth_year: 1965)

# Create Users with Devise compatible attributes
user1 = User.create(full_name: "Ivan Ivanov", email: "ivan@example.com", password: "password", password_confirmation: "password")
user2 = User.create(full_name: "Maria Petrova", email: "maria@example.com", password: "password", password_confirmation: "password")

# Create Books
book1 = Book.create(title: "Kobzar", year: 1840, author: author1)
book2 = Book.create(title: "Harry Potter and the Philosopher's Stone", year: 1997, author: author2)
book3 = Book.create(title: "Harry Potter and the Chamber of Secrets", year: 1998, author: author2)

# Create Posts
post1 = Post.create(title: "My First Post", body: "This is the body of my first post.", user: user1)
post2 = Post.create(title: "Another Post", body: "Content of another post by Ivan.", user: user1)
post3 = Post.create(title: "Maria's Thoughts", body: "A lovely thought from Maria.", user: user2)

# Create Loans
Loan.create(user: user1, book: book1, loan_date: Date.today, return_date: Date.today + 14.days)
Loan.create(user: user2, book: book2, loan_date: Date.today, return_date: Date.today + 21.days)

puts "Seeds created successfully!"
AdminUser.create!(email: 'admin@example.com', password: 'password', password_confirmation: 'password') if Rails.env.development?
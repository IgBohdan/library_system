class BooksController < ApplicationController
  before_action :set_author, only: [:new, :create]
  before_action :set_book, only: [:show, :edit, :update, :destroy]

  # GET /books/1
  def show
    @author = @book.author
  end

  # GET /authors/:author_id/books/new
def new
  if params[:author_id]
    @author = Author.find(params[:author_id])
    @book = @author.books.build
  else
    @book = Book.new
  end
end

  # POST /authors/:author_id/books
def create
  if params[:author_id]
    @author = Author.find(params[:author_id])
    @book = @author.books.build(book_params)
  else
    @book = Book.new(book_params)
  end

  if @book.save
    redirect_to @book, notice: "Book created"
  else
    render :new
  end
end

  # GET /books/1/edit
  def edit
  end

  # PATCH/PUT /books/1
  def update
    if @book.update(book_params)
      redirect_to @book, notice: "Book updated successfully."
    else
      render :edit
    end
  end

  # DELETE /books/1
  def destroy
    @book.destroy
    redirect_to author_books_path(@book.author), notice: "Book deleted successfully."
  end

  # GET /authors/:author_id/books
  def index
    if params[:author_id]
      @books = Author.find(params[:author_id]).books
    else
      @books = Book.all
    end
  end

  private

  def set_book
    @book = Book.find(params[:id])
  end

  def set_author
    @author = Author.find(params[:author_id])
  end

  def book_params
    params.require(:book).permit(:title, :year, :author_id)
  end
end

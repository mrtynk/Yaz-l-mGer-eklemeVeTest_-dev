class Api::V1::BooksController < ApplicationController
    # GET /api/v1/books
    def index
      # İlişkili Author ve Genre verilerini önyükle
      @books = Book.all.includes(:author, :genres) 
      render json: @books, include: [:author, :genres]
    end
  
    # GET /api/v1/books/:id
    def show
      @book = Book.find(params[:id])
      # Kitabın yazarını, türlerini ve ödünç alma geçmişini (loan) detaylı göster
      render json: @book, include: [
        :author, 
        :genres, 
        loans: { 
          include: [:member] 
        }
      ]
    rescue ActiveRecord::RecordNotFound
      render json: { error: "Kitap bulunamadı" }, status: :not_found
    end
  end
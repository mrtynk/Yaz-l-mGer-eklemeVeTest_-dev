class Author < ApplicationRecord
    has_many :books, dependent: :destroy # Yazar silinince kitapları da silinsin
    # Dolaylı ilişki: Bir yazarın kitapları üzerinden yapılan ödünç alma işlemleri
    has_many :loans, through: :books
  end
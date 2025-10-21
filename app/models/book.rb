class Book < ApplicationRecord
  belongs_to :author
  has_many :loans, dependent: :destroy # Kitap silinirse ödünç alma kayıtları da silinsin
  has_many :members, through: :loans # Hangi üyelerin bu kitabı aldığını görmek için
  
  has_and_belongs_to_many :genres # N:M ilişki
end
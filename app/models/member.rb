class Member < ApplicationRecord
    has_many :loans, dependent: :destroy # Üye silinirse ödünç alma kayıtları da silinsin
    has_many :books, through: :loans # Hangi kitapları aldığını görmek için
  end
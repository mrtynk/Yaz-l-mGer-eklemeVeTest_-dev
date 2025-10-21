class Loan < ApplicationRecord
  belongs_to :book
  belongs_to :member
  
  # Kütüphane kurallarına göre ödünç alım ve iade tarihleri zorunlu olabilir.
  validates :loan_date, presence: true
  validates :due_date, presence: true
end
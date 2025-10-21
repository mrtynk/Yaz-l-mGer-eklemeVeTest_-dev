# db/seeds.rb

# Temizlik
Loan.destroy_all
Book.destroy_all
Author.destroy_all
Member.destroy_all
Genre.destroy_all

puts "Veri tabanı temizlendi."

# 1. Yazarlar
author1 = Author.create!(name: "George Orwell")
author2 = Author.create!(name: "J.K. Rowling")

# 2. Türler (Genres)
genre_fiction = Genre.create!(name: "Roman")
genre_dystopia = Genre.create!(name: "Distopya")
genre_fantasy = Genre.create!(name: "Fantastik")

# 3. Üyeler
member1 = Member.create!(name: "Ali Veli", email: "ali@kutuphane.com")
member2 = Member.create!(name: "Ayşe Can", email: "ayse@kutuphane.com")

# 4. Kitaplar
book1 = author1.books.create!(
  title: "1984", 
  isbn: "978-0451524935", 
  published_year: 1949
)

book2 = author2.books.create!(
  title: "Harry Potter ve Felsefe Taşı", 
  isbn: "978-0747532699", 
  published_year: 1997
)

# N:M İlişkisi: Kitaplara tür ekleme
book1.genres << [genre_fiction, genre_dystopia]
book2.genres << [genre_fiction, genre_fantasy]

# 5. Ödünç Alma İşlemleri (Loans)
# Ali, 1984'ü ödünç aldı (Henüz iade etmedi)
Loan.create!(
  book: book1, 
  member: member1, 
  loan_date: Date.today, 
  due_date: 1.month.from_now
)

# Ayşe, Harry Potter'ı ödünç aldı ve iade etti
Loan.create!(
  book: book2, 
  member: member2, 
  loan_date: 2.months.ago, 
  due_date: 1.month.ago, 
  returned_at: 3.weeks.ago
)

puts "Test verileri başarıyla oluşturuldu."
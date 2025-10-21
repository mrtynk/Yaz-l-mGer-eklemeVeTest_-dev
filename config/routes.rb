Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      # Kitaplar için sadece okuma rotaları
      resources :books, only: [:index, :show]
      
      # Ödünç alma işlemleri için rota (CRUD yapabilirsiniz)
      resources :loans, only: [:index, :create, :update]
    end
  end
end
Rails.application.routes.draw do
  get "user_informations/index"
     
  devise_for :users, controllers: { registrations: 'registrations' }

  resources :users, only: [:index, :destroy]
  resources :tasks

  

  # Action Cable
   mount ActionCable.server => '/cable'
   root "home#index"
  # Admin dashboard
  get 'admin/dashboard', to: 'admin#dashboard'

  # User informations
  get "user_information", to: "user_informations#index"
end

Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "pages#home"

  # Registration flow
  get  "signup",          to: "users#invite_code", as: :signup
  post "signup/verify",   to: "users#verify_code", as: :verify_invite_code
  get  "signup/register", to: "users#new",         as: :register
  post "signup/register", to: "users#create"
  get  "signup/success",  to: "users#success",     as: :signup_success

  # Sign in / sign out
  get    "signin",  to: "sessions#new",     as: :signin
  post   "signin",  to: "sessions#create"
  delete "signout", to: "sessions#destroy", as: :signout

  # Dashboard (after sign in)
  get "dashboard", to: "dashboard#show", as: :dashboard
end

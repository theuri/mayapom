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

  # Invites (must come before chat_rooms so /chatbat/invite doesn't match :id)
  get  "chatbat/invite",       to: "invites#new",       as: :new_invite
  post "chatbat/invite",       to: "invites#create",    as: :invites
  get  "mailbox",              to: "invites#mailbox",    as: :mailbox
  post "invites/:id/accept",   to: "invites#accept",    as: :accept_invite
  post "invites/:id/decline",  to: "invites#decline",   as: :decline_invite
  post "invites/:id/read",     to: "invites#mark_read", as: :read_invite

  # ChatBat
  resources :chat_rooms, path: "chatbat", only: [ :index, :show ] do
    resources :messages, only: :create
  end
end

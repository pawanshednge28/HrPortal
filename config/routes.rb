Rails.application.routes.draw do
  resources :employee_requests
  resources :salary_structures
  resources :attendance_correction_requests
  resources :holidays
  resources :employee_documents
  resources :policy_documents
  resources :announcements
  resources :payroll_records
  resources :leave_types
  resources :leave_requests
  resources :attendance_logs
  resources :employees
  resources :departments
  devise_for :users
  resource :profile, only: %i[show edit update]
  resources :users, only: %i[index new create edit update] do
    post :reset_password, on: :member
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "dashboard#index"
end

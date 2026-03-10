Rails.application.routes.draw do
  devise_for :users

  root "dashboard#show"

  resource :dashboard, only: [ :show ]

  # Buildings with nested units and contact assignments
  resources :buildings do
    resources :units, only: [ :new, :create ]
    resources :contact_assignments, only: [ :create, :destroy ], shallow: true
  end

  # Standalone unit routes for editing/showing/deleting
  resources :units, only: [ :index, :show, :edit, :update, :destroy ] do
    resources :contact_assignments, only: [ :create, :destroy ], shallow: true
  end

  # Teams management
  resources :teams do
    resources :memberships, only: [ :create, :destroy, :update ], shallow: true
    resources :contacts, shallow: true
  end

  # Interventions with nested assignments, quotes, and a custom transition action
  resources :interventions do
    member do
      patch :transition
    end
    resources :intervention_assignments, only: [ :create, :destroy ], shallow: true
    resources :quotes, only: [ :new, :create, :show, :edit, :update ], shallow: true do
      member do
        patch :accept
        patch :reject
      end
    end
  end

  # Messages are shallow-nested under conversations
  resources :conversations, only: [] do
    resources :messages, only: [ :create ]
  end
  resources :messages, only: [ :edit, :update, :destroy ]

  # Global contacts view (across all of the user's teams)
  resources :contacts, only: [ :index ]
end

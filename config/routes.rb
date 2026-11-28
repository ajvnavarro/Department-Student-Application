Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
  root "home#index"
  resources :users
  resources :classlists do
    collection do
      get :export_pdf
      get :export_excel
    end
  end
  resources :sections do
    collection do
      get :export_pdf
      get :export_excel
    end
  end

  get "sections/:id/students", to: "sections#students", as: :section_students

  resources :subjects do
    collection do
      get :export_pdf
      get :export_excel
    end
  end
  resources :laboratories do
    collection do
      get :export_pdf
      get :export_excel
    end
  end
  resources :teachers do
    collection do
      get :export_pdf
      get :export_excel
    end
  end
  resources :students do
    collection do
      get :export_pdf
      get :export_excel
    end
  end
  resources :departments do
    collection do
      get :export_pdf
      get :export_excel
    end
  end
end

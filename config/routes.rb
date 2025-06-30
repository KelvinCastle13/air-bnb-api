Rails.application.routes.draw do
get "/rooms" => "rooms#index"
get "/rooms/:id" => "rooms#show"
post "/rooms" => "rooms#create"
patch "/rooms/:id" => "rooms#update"
delete "/rooms/:id" => "rooms#destroy"
end

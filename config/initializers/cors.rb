# config/initializers/cors.rb

Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins "http://localhost:3001"  # Next.js アプリの URL (通常は 3001 ポート)
    resource "*", headers: :any, methods: [ :get, :post, :put, :patch, :delete ]
  end
end

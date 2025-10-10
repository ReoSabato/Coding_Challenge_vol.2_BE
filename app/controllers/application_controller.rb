class ApplicationController < ActionController::Base
    # JSONリクエストに対するCSRF保護を無効化
    protect_from_forgery with: :null_session, if: -> { request.format.json? }
  end
  
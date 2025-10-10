class PostsController < ApplicationController
  def index
    @posts = Post.all  # Postモデルのデータをすべて取得
    render json: @posts # そのデータをJSON形式で返す
  end
end

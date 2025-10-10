class ItemsController < ApplicationController
  before_action :set_item, only: %i[ show edit update destroy ]

  # GET /items
  def index
    @item = Item.all
    render json: @item
  end

  # GET /items/:id
  def show
    @item = Item.find(params[:id])
    render json: @item
  end

  # POST /items
  def create
    @item = Item.new(item_params)
    if @item.save
      render json: @item, status: :created
    else
      render json: @item.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /items/:id
  def update
    if @item.update(item_params)
      render json: @item
    else
      render json: @item.errors, status: :unprocessable_entity
    end
  end

  def edit
    @item = Item.find(params[:id])
  end

  # DELETE /items/:id
  def destroy
    @item = Item.find(params[:id])

    if @item.destroy
      render json: { message: "勘定科目が削除されました。" }, status: :ok
    else
      render json: { error: "削除に失敗しました。" }, status: :unprocessable_entity
    end
  end

  private

  def set_item
    @item = Item.find_by(id: params[:id])
    unless @item
      render json: { error: "該当の勘定科目が見つかりません" }, status: :not_found
    end
  end

  def item_params
    # `description`を削除して、`code`と`transaction_type`を許可
    params.require(:item).permit(:code, :name, :debit_credit)
  end
end

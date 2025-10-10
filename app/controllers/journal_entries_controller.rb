class JournalEntriesController < ApplicationController
  # 仕訳一覧を取得するアクション
  def index
    @journal_entries = JournalEntry.all
    render json: @journal_entries
  end

  # 仕訳を新規作成するアクション
  def create
    # 日付をTokyoタイムゾーンに変換
    transaction_date = params[:journal_entry][:transaction_date]
    params[:journal_entry][:transaction_date] = Time.zone.parse(transaction_date).in_time_zone("Asia/Tokyo")

    @journal_entry = JournalEntry.new(journal_entry_params)

    if @journal_entry.save
      render json: { message: "Journal entry created successfully" }, status: :created
    else
      render json: { errors: @journal_entry.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # 編集用データを取得するアクション
  def edit
    @journal_entry = JournalEntry.find(params[:id])
    render json: @journal_entry
  end

  # 更新処理を行うアクション
  def update
    @journal_entry = JournalEntry.find(params[:id])

    # 日付をTokyoタイムゾーンに変換
    transaction_date = params[:journal_entry][:transaction_date]
    params[:journal_entry][:transaction_date] = Time.zone.parse(transaction_date).in_time_zone("Asia/Tokyo")

    if @journal_entry.update(journal_entry_params)
      render json: { message: "Journal entry updated successfully" }, status: :ok
    else
      render json: { errors: @journal_entry.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # 複数の仕訳を削除するアクション
  def destroy_multiple
    ids = params[:ids]
    if ids.present?
      # IDsに基づいて仕訳を削除
      JournalEntry.where(id: ids).destroy_all
      render json: { message: "Journal entries deleted successfully" }, status: :ok
    else
      render json: { error: "No entries selected for deletion" }, status: :unprocessable_entity
    end
  end

  private

  # Strong parametersの設定
  def journal_entry_params
    params.require(:journal_entry).permit(
      :transaction_date, :debit_account, :debit_amount, :credit_account,
      :credit_amount, :description, :memo
    )
  end
end

class UpdateItems < ActiveRecord::Migration[6.0]
  def change
    add_column :items, :debit_credit, :string, default: '借方'
  end
end

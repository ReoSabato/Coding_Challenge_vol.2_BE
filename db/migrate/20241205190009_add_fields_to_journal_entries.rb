class AddFieldsToJournalEntries < ActiveRecord::Migration[6.0]
  def change
    create_table :journal_entries do |t|
      t.date :transaction_date
      t.string :debit_account
      t.decimal :debit_amount
      t.string :credit_account
      t.decimal :credit_amount
      t.string :description
      t.string :memo

      t.timestamps
    end
  end
end

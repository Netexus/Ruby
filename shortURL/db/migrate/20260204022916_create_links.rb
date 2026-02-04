class CreateLinks < ActiveRecord::Migration[8.0]
  def change
    create_table :links do |t|
      t.text :original_url
      t.string :short_code
      t.references :user, null: false, foreign_key: true
      t.integer :clicks_count

      t.timestamps
    end
    add_index :links, :short_code
  end
end

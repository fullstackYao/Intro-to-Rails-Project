class CreateCafes < ActiveRecord::Migration[8.0]
  def change
  create_table :cafes do |t|
      t.string :name
      t.string :address
      t.string :postal
      t.string :website
      t.references :neighborhood, null: false, foreign_key: true

      t.timestamps
    end
  end
end

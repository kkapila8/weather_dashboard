class CreateWeathers < ActiveRecord::Migration[8.1]
  def change
    create_table :weathers do |t|
      t.float :temperature
      t.string :condition
      t.integer :humidity
      t.references :city, null: false, foreign_key: true

      t.timestamps
    end
  end
end

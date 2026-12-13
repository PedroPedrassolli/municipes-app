class CreateEnderecos < ActiveRecord::Migration[8.1]
  def change
    create_table :enderecos do |t|
      t.references :municipe, null: false, foreign_key: true, index: { unique: true }
      t.string :zipcode, null: false, limit: 8
      t.string :address, null: false
      t.string :complement, null: false
      t.string :neighborhood, null: false
      t.string :city, null: false
      t.string :state, null: false, limit: 2
      t.timestamps
    end
  end
end

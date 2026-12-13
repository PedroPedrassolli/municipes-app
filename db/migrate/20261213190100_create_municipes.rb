class CreateMunicipes < ActiveRecord::Migration[8.1]
  def change
    create_table :municipes do |t|
      t.string :name, null: false
      t.string :cpf, null: false, limit: 11
      t.string :cns, null: false, limit: 15
      t.string :email, null: false
      t.date :birthdate, null: false
      t.string :phone, null: false, limit: 11
      t.boolean :status, null: false, default: true
      t.timestamps
    end

    add_index :municipes, :name
    add_index :municipes, :cpf, unique: true
    add_index :municipes, :cns, unique: true
    add_index :municipes, :email, unique: true
    add_index :municipes, :phone, unique: true
  end
end

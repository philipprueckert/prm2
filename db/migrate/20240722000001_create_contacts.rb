class CreateContacts < ActiveRecord::Migration[7.1]
  def change
    create_table :contacts do |t|
      t.string :first_name
      t.string :last_name
      t.string :email
      t.string :phone
      t.date :birthday
      t.string :city
      t.string :country
      t.text :notes
      t.datetime :last_contacted_at
      t.datetime :next_touch_at
      t.integer :frequency_cluster, default: 0, null: false

      t.timestamps
    end

    add_index :contacts, :last_contacted_at
    add_index :contacts, :next_touch_at
  end
end

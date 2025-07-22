class CreateInteractions < ActiveRecord::Migration[7.1]
  def change
    create_table :interactions do |t|
      t.references :contact, null: false, foreign_key: true
      t.datetime :happened_at
      t.string :channel
      t.text :notes

      t.timestamps
    end
  end
end

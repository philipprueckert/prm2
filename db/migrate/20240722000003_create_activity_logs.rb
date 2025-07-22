class CreateActivityLogs < ActiveRecord::Migration[7.1]
  def change
    create_table :activity_logs do |t|
      t.string :item_type
      t.integer :item_id
      t.string :action
      t.jsonb :data
      t.datetime :created_at, null: false
    end
    add_index :activity_logs, [:item_type, :item_id]
  end
end

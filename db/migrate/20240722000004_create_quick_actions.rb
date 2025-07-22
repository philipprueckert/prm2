class CreateQuickActions < ActiveRecord::Migration[7.1]
  def change
    create_table :quick_actions do |t|
      t.string :name
      t.string :command
      t.integer :position

      t.timestamps
    end
  end
end

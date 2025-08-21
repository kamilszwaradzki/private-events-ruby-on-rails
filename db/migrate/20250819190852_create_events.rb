class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.text :title
      t.datetime :start_at
      t.text :location
      t.references :creator, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end

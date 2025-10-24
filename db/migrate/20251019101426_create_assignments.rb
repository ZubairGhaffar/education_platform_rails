class CreateAssignments < ActiveRecord::Migration[8.0]
  def change
    create_table :assignments do |t|
      t.string :title
      t.text :description
      t.datetime :due_date
      t.references :course, null: false, foreign_key: true
      t.references :professor, null: false, foreign_key: { to_table: :users }
      t.timestamps
    end
  end
end

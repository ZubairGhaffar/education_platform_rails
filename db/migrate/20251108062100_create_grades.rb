class CreateGrades < ActiveRecord::Migration[8.0]
  def change
    create_table :grades do |t|
      t.belongs_to :submission, null: false, foreign_key: true
      t.belongs_to :question, null: false, foreign_key: true
      t.decimal :points_earned
      t.text :feedback

      t.timestamps
    end
  end
end

class CreateQuestions < ActiveRecord::Migration[8.0]
  def change
    create_table :questions do |t|
      t.references :assignment, null: false, foreign_key: true
      t.text :content
      t.string :question_type
      t.integer :points

      t.timestamps
    end
  end
end

# db/migrate/20251108071112_create_simplified_grades.rb
class CreateSimplifiedGrades < ActiveRecord::Migration[7.0]
  def change
    # Drop old tables if they exist (with proper dependency order)
    drop_table :grades, if_exists: true
    drop_table :answers, if_exists: true
    drop_table :questions, if_exists: true

    # Create simplified grades table
    create_table :grades do |t|
      t.references :submission, null: false, foreign_key: true
      t.decimal :points_earned, precision: 5, scale: 2
      t.decimal :max_points, precision: 5, scale: 2, default: 100
      t.text :feedback
      t.timestamps
    end
  end
end

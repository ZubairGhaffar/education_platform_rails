# db/migrate/20251108071111_remove_questions_and_related_tables.rb
class RemoveQuestionsAndRelatedTables < ActiveRecord::Migration[7.0]
  def change
    # Remove foreign key constraints first
    remove_foreign_key :answers, :questions if foreign_key_exists?(:answers, :questions)
    remove_foreign_key :grades, :questions if foreign_key_exists?(:grades, :questions)
    remove_foreign_key :answers, :submissions if foreign_key_exists?(:answers, :submissions)
    remove_foreign_key :grades, :submissions if foreign_key_exists?(:grades, :submissions)

    # Drop tables in correct order (dependencies first)
    drop_table :grades, if_exists: true
    drop_table :answers, if_exists: true
    drop_table :questions, if_exists: true
  end
end

class AddNotesToSubmissions < ActiveRecord::Migration[8.0]
  def change
    add_column :submissions, :notes, :text
  end
end

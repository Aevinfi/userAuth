class AddDefaultToCompletedInTodos < ActiveRecord::Migration[8.0]
  def change
     change_column_default :todos, :completed, false
  end
end
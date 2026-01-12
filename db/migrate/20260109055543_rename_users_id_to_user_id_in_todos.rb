class RenameUsersIdToUserIdInTodos < ActiveRecord::Migration[8.0]
  def change
    remove_foreign_key :todos, column: :users_id
    rename_column :todos, :users_id, :user_id
    add_foreign_key :todos, :users
  end
end

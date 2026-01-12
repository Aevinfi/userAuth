class AddDateOfBirthToPersonalDetails < ActiveRecord::Migration[8.0]
  def change
    add_column :personal_details, :date_of_birth, :date
  end
end

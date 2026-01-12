class AddAddressToPersonalDetails < ActiveRecord::Migration[8.0]
  def change
    add_column :personal_details, :address, :text
  end
end

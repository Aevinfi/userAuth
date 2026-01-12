class CreatePersonalDetails < ActiveRecord::Migration[8.0]
  def change
    create_table :personal_details do |t|
      t.string :name
      t.string :pincode
      t.string :city
      t.string :state
      t.string :district
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end

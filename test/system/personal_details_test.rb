require "application_system_test_case"

class PersonalDetailsTest < ApplicationSystemTestCase
  setup do
    @personal_detail = personal_details(:one)
  end

  test "visiting the index" do
    visit personal_details_url
    assert_selector "h1", text: "Personal details"
  end

  test "should create personal detail" do
    visit personal_details_url
    click_on "New personal detail"

    fill_in "City", with: @personal_detail.city
    fill_in "District", with: @personal_detail.district
    fill_in "Name", with: @personal_detail.name
    fill_in "Pincode", with: @personal_detail.pincode
    fill_in "State", with: @personal_detail.state
    fill_in "User", with: @personal_detail.user_id
    click_on "Create Personal detail"

    assert_text "Personal detail was successfully created"
    click_on "Back"
  end

  test "should update Personal detail" do
    visit personal_detail_url(@personal_detail)
    click_on "Edit this personal detail", match: :first

    fill_in "City", with: @personal_detail.city
    fill_in "District", with: @personal_detail.district
    fill_in "Name", with: @personal_detail.name
    fill_in "Pincode", with: @personal_detail.pincode
    fill_in "State", with: @personal_detail.state
    fill_in "User", with: @personal_detail.user_id
    click_on "Update Personal detail"

    assert_text "Personal detail was successfully updated"
    click_on "Back"
  end

  test "should destroy Personal detail" do
    visit personal_detail_url(@personal_detail)
    click_on "Destroy this personal detail", match: :first

    assert_text "Personal detail was successfully destroyed"
  end
end

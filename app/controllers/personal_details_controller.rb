class PersonalDetailsController < ApplicationController
  before_action :require_login

  # SHOW (only ONE record per user)
  def show
    @personal_detail = current_user.personal_detail
    redirect_to new_personal_detail_path, alert: "Please add your details first" unless @personal_detail
  end

  # NEW (form)
  def new
    if current_user.personal_detail.present?
      redirect_to personal_detail_path, alert: "Personal details already exist"
    else
      @personal_detail = current_user.build_personal_detail
    end
  end

  # CREATE (only once)
  def create
    if current_user.personal_detail.present?
      redirect_to personal_detail_path, alert: "Personal details already exist"
      return
    end

    @personal_detail = current_user.build_personal_detail(personal_detail_params)

    if @personal_detail.save
      redirect_to personal_detail_path, notice: "Details saved successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # EDIT (optional but recommended)
  def edit
    @personal_detail = current_user.personal_detail
  end

  # UPDATE (same record)
  def update
    @personal_detail = current_user.personal_detail

    if @personal_detail.update(personal_detail_params)
      redirect_to personal_detail_path, notice: "Details updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE (only user's record)
  def destroy
    @personal_detail = current_user.personal_detail
    @personal_detail.destroy if @personal_detail

    redirect_to new_personal_detail_path, notice: "Personal details deleted"
  end

  private

  def personal_detail_params
    params.require(:personal_detail).permit(
      :name,
      :address,
      :pincode,
      :city,
      :state,
      :district,
      :date_of_birth
    )
  end
end

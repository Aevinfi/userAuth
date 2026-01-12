class PersonalDetailsController < ApplicationController
  before_action :set_personal_detail, only: %i[show edit update destroy]

  # GET /personal_details
  def index
    @personal_detail = current_user.personal_detail
  end

  # GET /personal_details/1
  def show
  end

  # GET /personal_details/new
  def new
    @personal_detail = current_user.build_personal_detail
  end

  # GET /personal_details/1/edit
  def edit
  end

  # POST /personal_details
  def create
    @personal_detail = current_user.build_personal_detail(personal_detail_params)

    if @personal_detail.save
      redirect_to @personal_detail, notice: "Personal detail created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /personal_details/1
  def update
    if @personal_detail.update(personal_detail_params)
      redirect_to @personal_detail, notice: "Personal detail was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /personal_details/1
  def destroy
    @personal_detail.destroy
    redirect_to personal_details_path, notice: "Personal detail was successfully destroyed."
  end

  private

  def set_personal_detail
    @personal_detail = current_user.personal_detail
  end

  def personal_detail_params
    params.require(:personal_detail)
          .permit(:name, :pincode, :city, :state, :district)
  end
end

class PincodesController < ApplicationController
  def show
    response = HTTParty.get(
      "http://www.postalpincode.in/api/pincode/#{params[:pincode]}"
    )
    @pinData = response.parsed_response

    render json: @pinData
  end
end

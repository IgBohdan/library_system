class SurveyController < ApplicationController
  def new
  end

  def submit
    @data = params[:survey]
  end
end

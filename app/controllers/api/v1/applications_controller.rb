class Api::V1::ApplicationsController < Api::V1::BaseController
  before_action :find_application, only: [:show, :update]
  
  def create
    @application = ApplicationModel.new(application_params)
    
    if @application.save
      render json: application_response(@application), status: :created
    else
      render json: { error: @application.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  def show
    render json: application_response(@application)
  end
  
  def update
    if @application.update(application_params)
      render json: application_response(@application)
    else
      render json: { error: @application.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  private
  
  def find_application
    @application = ApplicationModel.find_by!(token: params[:token])
  end
  
  def application_params
    params.require(:application).permit(:name)
  end
  
  def application_response(application)
    {
      token: application.token,
      name: application.name,
      chats_count: application.chats_count
    }
  end
end
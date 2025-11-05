class Api::V1::ChatsController < Api::V1::BaseController
  before_action :find_application
  before_action :find_chat, only: [:show]
  
  def create
    @chat = @application.chats.build
    
    if @chat.save
      render json: chat_response(@chat), status: :created
    else
      render json: { error: @chat.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  def index
    @chats = @application.chats.order(:number)
    render json: @chats.map { |chat| chat_response(chat) }
  end
  
  def show
    render json: chat_response(@chat)
  end
  
  private
  
  def find_application
    @application = ApplicationModel.find_by!(token: params[:application_token])
  end
  
  def find_chat
    @chat = @application.chats.find_by!(number: params[:number])
  end
  
  def chat_response(chat)
    {
      number: chat.number,
      messages_count: chat.messages_count,
      created_at: chat.created_at
    }
  end
end
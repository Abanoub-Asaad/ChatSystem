class Api::V1::ChatsController < Api::V1::BaseController
  before_action :find_application
  before_action :find_chat, only: [:show]
  
  def create
    chat_number = REDIS_CLIENT.incr("chat_counter:#{@application.id}")
    
    # Queue job for async persistence
    CreateChatJob.perform_async(@application.id, chat_number)
    
    # Return immediate response
    render json: {
      number: chat_number,
      messages_count: 0,
      created_at: Time.current
    }, status: :created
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
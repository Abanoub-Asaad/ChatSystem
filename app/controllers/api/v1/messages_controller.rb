class Api::V1::MessagesController < Api::V1::BaseController
  before_action :find_application
  before_action :find_chat
  before_action :find_message, only: [:show]
  
  def create
    message_number = REDIS_CLIENT.incr("message_counter:#{@chat.id}")
    
    # Queue job for async persistence
    CreateMessageJob.perform_async(@chat.id, message_number, message_params[:body])
    
    # Return immediate response
    render json: {
      number: message_number,
      body: message_params[:body],
      created_at: Time.current
    }, status: :created
  end
  
  def index
    @messages = @chat.messages.order(:number)
    render json: @messages.map { |message| message_response(message) }
  end
  
  def show
    render json: message_response(@message)
  end
  
  def search
    query = params[:q]
    return render json: { error: 'Query parameter is required' }, status: :bad_request if query.blank?
    
    # Mock search response for now
    # results = @chat.messages.where('body LIKE ?', "%#{query}%").order(:number)
    results = Message.search_elasticsearch(query, @chat.id).order(:number)
    render json: results.map { |message| message_response(message) }
  end
  
  private
  
  def find_application
    @application = ApplicationModel.find_by!(token: params[:application_token])
  end
  
  def find_chat
    @chat = @application.chats.find_by!(number: params[:chat_number])
  end
  
  def find_message
    @message = @chat.messages.find_by!(number: params[:number])
  end
  
  def message_params
    params.require(:message).permit(:body)
  end
  
  def message_response(message)
    {
      number: message.number,
      body: message.body,
      created_at: message.created_at
    }
  end
end
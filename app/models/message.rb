class Message < ApplicationRecord
  belongs_to :chat
  
  validates :body, presence: true
  validates :number, uniqueness: { scope: :chat_id }, allow_blank: true
  
  before_validation :set_number, on: :create
  
  private
  
  def set_number
    return if number.present?
    
    last_message = chat.messages.order(:number).last
    self.number = last_message ? last_message.number + 1 : 1
  end
end
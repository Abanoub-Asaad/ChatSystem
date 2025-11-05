require 'elasticsearch/model'

class Message < ApplicationRecord
  include Elasticsearch::Model
  include Elasticsearch::Model::Callbacks
  
  belongs_to :chat
  
  validates :body, presence: true
  validates :number, presence: true, uniqueness: { scope: :chat_id }
  
  before_create :set_number
  
  index_name "messages_#{Rails.env}"
  
  mapping do
    indexes :body, type: 'text', analyzer: 'standard'
    indexes :chat_id, type: 'integer'
    indexes :number, type: 'integer'
  end
  
  def as_indexed_json(options = {})
    {
      body: body,
      chat_id: chat_id,
      number: number
    }
  end
  
  private
  
  def set_number
    return if number.present?
    
    last_message = chat.messages.order(:number).last
    self.number = last_message ? last_message.number + 1 : 1
  end
end
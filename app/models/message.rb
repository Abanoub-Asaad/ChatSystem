class Message < ApplicationRecord
  belongs_to :chat
  
  validates :body, presence: true
  validates :number, uniqueness: { scope: :chat_id }, allow_blank: true
  
  before_validation :set_number, on: :create
  after_create :index_to_elasticsearch
  after_update :index_to_elasticsearch
  after_destroy :remove_from_elasticsearch
  
  def self.search_elasticsearch(query, chat_id)
    response = ELASTICSEARCH_CLIENT.search(
      index: 'messages',
      body: {
        query: {
          bool: {
            must: [
              { term: { chat_id: chat_id } },
              { 
                wildcard: { 
                  "body.keyword": {
                    value: "*#{query}*",
                    case_insensitive: true
                  }
                }
              }
            ]
          }
        }
      }
    )
    
    ids = response['hits']['hits'].map { |hit| hit['_source']['id'] }
    where(id: ids)
  rescue Elasticsearch::Transport::Transport::Errors::NotFound
    none
  end
  
  private
  
  def set_number
    return if number.present?
    
    last_message = chat.messages.order(:number).last
    self.number = last_message ? last_message.number + 1 : 1
  end
  
  def index_to_elasticsearch
    ELASTICSEARCH_CLIENT.index(
      index: 'messages',
      id: id,
      body: {
        id: id,
        body: body,
        chat_id: chat_id,
        number: number,
        created_at: created_at
      }
    )
  rescue => e
    Rails.logger.error "Failed to index message #{id}: #{e.message}"
  end
  
  def remove_from_elasticsearch
    ELASTICSEARCH_CLIENT.delete(
      index: 'messages',
      id: id
    )
  rescue => e
    Rails.logger.error "Failed to remove message #{id}: #{e.message}"
  end
end
class Chat < ApplicationRecord
  belongs_to :application_model, foreign_key: 'application_id'
  has_many :messages, dependent: :destroy
  
  validates :number, uniqueness: { scope: :application_id }, allow_blank: true
  
  before_validation :set_number, on: :create
  
  private
  
  def set_number
    return if number.present?
    
    self.number = REDIS_CLIENT.incr("chat_counter:#{application_id}")
  end
end
class Chat < ApplicationRecord
  belongs_to :application_model, foreign_key: 'application_id'
  has_many :messages, dependent: :destroy
  
  validates :number, presence: true, uniqueness: { scope: :application_id }
  
  before_create :set_number
  
  private
  
  def set_number
    return if number.present?
    
    last_chat = application_model.chats.order(:number).last
    self.number = last_chat ? last_chat.number + 1 : 1
  end
end
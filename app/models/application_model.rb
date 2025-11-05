class ApplicationModel < ApplicationRecord
  self.table_name = 'applications'
  
  has_many :chats, foreign_key: 'application_id', dependent: :destroy
  
  validates :name, presence: true
  validates :token, uniqueness: true, allow_blank: true
  
  before_validation :generate_token, on: :create
  
  private
  
  def generate_token
    return if token.present?
    
    loop do
      self.token = SecureRandom.hex(16)
      break unless self.class.exists?(token: token)
    end
  end
end
class ApplicationModel < ApplicationRecord
  self.table_name = 'applications'
  
  has_many :chats, dependent: :destroy
  
  validates :name, presence: true
  validates :token, presence: true, uniqueness: true
  
  before_create :generate_token
  
  private
  
  def generate_token
    self.token = SecureRandom.hex(16) while token.blank? || self.class.exists?(token: token)
  end
end
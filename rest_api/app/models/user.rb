class User < ApplicationRecord
  has_secure_password
  
  has_many :todos, foreign_key: :created_by_id, dependent: :destroy
  
  validates_presence_of :name, :email, :password_digest
  validates :email, uniqueness: { case_sensitive: false }
  
  before_create :generate_auth_token
  
  private
  
  def generate_auth_token
    self.auth_token = SecureRandom.hex(20)
  end
end

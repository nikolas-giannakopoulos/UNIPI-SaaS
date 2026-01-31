class User < ApplicationRecord
  # Κρυπτογράφηση password με bcrypt
  has_secure_password
  
  # Σχέσεις με άλλα models
  has_many :todos, foreign_key: :created_by_id, dependent: :destroy
  
  # Validations
  validates_presence_of :name, :email, :password_digest
  validates :email, uniqueness: { case_sensitive: false }  # το email πρέπει να είναι unique
  
  # Callbacks - δημιουργία token πριν τη δημιουργία χρήστη
  before_create :generate_auth_token
  
  private
  
  # Δημιουργία απλού authentication token
  def generate_auth_token
    self.auth_token = SecureRandom.hex(20)
  end
end

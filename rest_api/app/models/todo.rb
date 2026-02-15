class Todo < ApplicationRecord
  belongs_to :user, foreign_key: :created_by_id
  has_many :items, dependent: :destroy
  
  validates_presence_of :title, :created_by_id
end

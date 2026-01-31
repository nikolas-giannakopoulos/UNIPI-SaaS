class Todo < ApplicationRecord
  # Σχέσεις - κάθε todo ανήκει σε έναν user και έχει πολλά items  
  belongs_to :user, foreign_key: :created_by_id
  has_many :items, dependent: :destroy  # όταν διαγράφεται το todo, διαγράφονται και τα items
  
  # Validations
  validates_presence_of :title, :created_by_id
end

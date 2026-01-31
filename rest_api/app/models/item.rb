class Item < ApplicationRecord
  # Κάθε item ανήκει σε ένα todo
  belongs_to :todo
  
  # Validations - το name είναι υποχρεωτικό
  validates_presence_of :name
end

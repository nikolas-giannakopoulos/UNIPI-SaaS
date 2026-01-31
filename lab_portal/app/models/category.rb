class Category < ApplicationRecord
  has_many :post_categories, dependent: :destroy
  has_many :posts, through: :post_categories

  validates :name, presence: true, uniqueness: { case_sensitive: false }

  # Callback gia na to kanei normalize
  before_save :normalize_name

  private

  def normalize_name
    self.name = name.strip.titleize
  end
end

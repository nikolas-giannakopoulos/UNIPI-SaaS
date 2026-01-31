class Post < ApplicationRecord
  belongs_to :user
  has_many :post_categories, dependent: :destroy #ean diagraftei ena post, diagrafetai kai to relation
  has_many :categories, through: :post_categories

  validates :title, presence: true, length: { minimum: 3, maximum: 200 }
  validates :content, presence: true, length: { minimum: 10 }

  # Scopes
  scope :recent, -> { order(created_at: :desc) } #Descending tajinomisi
  scope :by_category, ->(category_id) { joins(:categories).where(categories: { id: category_id }) }
  scope :search, ->(query) do
    where("title LIKE ? OR content LIKE ?", "%#{query}%", "%#{query}%") if query.present?
  end

  # Dixnei ta categories se string under the post
  def category_names
    categories.pluck(:name).join(", ")
  end
end

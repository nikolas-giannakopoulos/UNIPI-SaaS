require 'rails_helper'

RSpec.describe Todo, type: :model do
  it { should belong_to(:user).with_foreign_key(:created_by_id) }
  it { should have_many(:items).dependent(:destroy) }

  it { should validate_presence_of(:title) }
  it { should validate_presence_of(:created_by_id) }
end

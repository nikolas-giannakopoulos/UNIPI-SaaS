require 'rails_helper'

RSpec.describe Item, type: :model do
  # Association tests
  it { should belong_to(:todo) }

  # Validation tests
  it { should validate_presence_of(:name) }

  # Test default value for done
  describe 'default values' do
    let(:item) { create(:item) }

    it 'should default done to false' do
      expect(item.done).to eq(false)
    end
  end
end

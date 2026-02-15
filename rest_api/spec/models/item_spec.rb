require 'rails_helper'

RSpec.describe Item, type: :model do
  it { should belong_to(:todo) }

  it { should validate_presence_of(:name) }

  describe 'default values' do
    let(:item) { create(:item) }

    it 'should default done to false' do
      expect(item.done).to eq(false)
    end
  end
end

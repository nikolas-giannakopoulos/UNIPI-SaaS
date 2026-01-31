require 'rails_helper'

RSpec.describe User, type: :model do
  # Association tests
  it { should have_many(:todos).with_foreign_key(:created_by_id).dependent(:destroy) }

  # Validation tests
  it { should validate_presence_of(:name) }
  it { should validate_presence_of(:email) }
  it { should validate_presence_of(:password_digest) }
  
  describe 'email uniqueness' do
    subject { build(:user) }
    it { should validate_uniqueness_of(:email).case_insensitive }
  end

  # Test password encryption
  describe 'password encryption' do
    let(:user) { build(:user, password: 'testpassword') }

    it 'should encrypt password using bcrypt' do
      expect(user.password_digest).not_to be_nil
    end
  end
end

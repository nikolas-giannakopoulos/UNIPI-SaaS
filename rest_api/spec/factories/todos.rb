FactoryBot.define do
  factory :todo do
    title { Faker::Lorem.word }
    created_by_id { create(:user).id }
  end
end

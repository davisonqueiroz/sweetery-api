FactoryBot.define do
  factory :disposal_reason do
    sequence(:name) { |n| "expired_#{n}" }
    active { true }
    association :created_by, factory: :user
  end
end

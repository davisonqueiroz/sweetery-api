FactoryBot.define do
  factory :stock_location_type do
    sequence(:name) { |n| "freezer#{n}" }
    active { true }
    association :created_by, factory: :user
  end
end

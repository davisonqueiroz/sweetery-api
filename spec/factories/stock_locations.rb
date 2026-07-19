FactoryBot.define do
  factory :stock_location do
    sequence(:name) { |n| "production_freezer#{n}" }
    association :stock_location_type
    is_sellable { false }
    active { true }
  end
end

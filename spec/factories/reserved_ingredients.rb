FactoryBot.define do
  factory :reserved_ingredient do
    association :stock_item
    quantity { 1.0 }
    status { 0 }
    expires_at { "2026-05-24 16:19:22" }
    association :created_by, factory: :user
    for_stock_item

    trait :for_stock_item do
      association :destiny, factory: :stock_item
    end
  end
end

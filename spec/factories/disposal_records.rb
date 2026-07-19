FactoryBot.define do
  factory :disposal_record do
    record_type { 0 }
    quantity { 1.5 }
    association :measurement_unit
    association :disposal_reason
    estimated_value { 12.98 }
    for_stock_item
    association :created_by, factory: :user

    trait :for_stock_item do
      association :origin, factory: :stock_item
    end

    # TODO: create traits for others origins when implemented
  end
end

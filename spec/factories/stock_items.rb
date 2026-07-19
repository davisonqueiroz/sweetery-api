FactoryBot.define do
  factory :stock_item do
    association :stock_batch
    association :stock_location
    initial_quantity { 1.5 }
    current_quantity { 1.5 }
    reserved_quantity { 0 }
    status { 0 }

    trait :reserved do
      reserved_quantity { 1.5 }
    end

    trait :partial do
      reserved_quantity { 0.5 }
    end

    trait :discarded do
      status { 4 }
    end
  end
end

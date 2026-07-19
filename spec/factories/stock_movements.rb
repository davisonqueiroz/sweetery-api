FactoryBot.define do
  factory :stock_movement do
    association :stock_item
    stock_location { stock_item.stock_location }
    movement_type { 0 }
    quantity { 1.5 }
    previous_quantity { 1.5 }
    resulting_quantity { 3.0 }
    unit_cost { "9.99" }
    reversal_movement { nil }
    observation { "this is an example of observation" }
    for_stock_item
    association :created_by, factory: :user

    trait :for_stock_item do
      association :destiny, factory: :stock_item
    end

    trait :entry do
      association :destiny, factory: :stock_item
    end

    trait :reserve do
      movement_type { 1 }
      quantity { 1.0 }
      previous_quantity { 1.5 }
      resulting_quantity { 0.5 }
      # TODO: implements reserve with correct destiny and associations
    end

    trait :reserve_release do
      movement_type { 2 }
      for_stock_item
    end

    trait :consumption do
      movement_type { 3 }
      quantity { 1.0 }
      previous_quantity { 1.5 }
      resulting_quantity { 0.5 }
    end

    trait :discard do
      movement_type { 4 }
      quantity { 1.0 }
      previous_quantity { 1.5 }
      resulting_quantity { 0.5 }
      # TODO: implements discard with correct destiny and associations
    end

    trait :inventory_adjustment do
      movement_type { 5 }
      quantity { 1.2 }
      previous_quantity { 1.5 }
      resulting_quantity { 2.7 }
      for_stock_item
    end

    trait :reversion do
      movement_type { 6 }
      association :reversal_movement, factory: :stock_movement
    end

    trait :transfer do
      movement_type { 7 }
      association :destiny, factory: :stock_location
      # TODO: implements trasnfer with correct destiny and associations
    end
  end
end

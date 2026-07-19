FactoryBot.define do
  factory :stock_batch do
    association :ingredient_product
    association :supplier
    batch_code { "023452341233423234534" }
    manufactured_at { 3.days.ago }
    due_date { 10.days.from_now }
    unit_cost { 10.02 }
    received_at { Time.current }
    observation { "this is example of observation" }
    association :created_by, factory: :user
  end
end

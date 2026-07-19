require 'rails_helper'

RSpec.describe StockBatch, type: :model do
  describe "create stock_batch" do
    let!(:stock_batch) { create(:stock_batch) }
    context "when creation is sucessfull" do
      it "creates a stock_batch" do
        expect(stock_batch).to be_valid
      end

      it "creates a stock_batch without observation" do
        stock_batch = create(:stock_batch, observation: nil)

        expect(stock_batch).to be_valid
      end
      it "creates a stock_batch without supplier" do
        stock_batch = create(:stock_batch, supplier: nil)

        expect(stock_batch).to be_valid
      end
    end

    context "when creation is invalid" do
      it "unit_cost less than 0" do
        invalid_stock_batch = build(:stock_batch, unit_cost: -1)

        expect(invalid_stock_batch).to be_invalid
        expect(invalid_stock_batch.errors[:unit_cost]).to include("must be greater than 0")
      end

      it "unit_cost equal 0" do
        invalid_stock_batch = build(:stock_batch, unit_cost: 0)

        expect(invalid_stock_batch).to be_invalid
        expect(invalid_stock_batch.errors[:unit_cost]).to include("must be greater than 0")
      end

      it "unit_cost not is number" do
        invalid_stock_batch = build(:stock_batch, unit_cost: "other_value")

        expect(invalid_stock_batch).to be_invalid
        expect(invalid_stock_batch.errors[:unit_cost]).to include("is not a number")
      end

      it "due_date less than received_at" do
        invalid_due_date = 1.day.ago
        received_at = Time.current
        invalid_stock_batch = build(:stock_batch,
                                      due_date: invalid_due_date,
                                      received_at: received_at)

        expect(invalid_stock_batch).to be_invalid
        expect(invalid_stock_batch.errors[:due_date]).to include("The due_date cannot be earlier than the received_at")
      end

      it "due_date less than manufactured_at" do
        invalid_due_date = 1.day.ago
        manufactured_at = Time.current
        invalid_stock_batch = build(:stock_batch,
                                      due_date: invalid_due_date,
                                      manufactured_at: manufactured_at)

        expect(invalid_stock_batch).to be_invalid
        expect(invalid_stock_batch.errors[:due_date]).to include("The due_date cannot be earlier than the manufactured_at")
      end

      it "supplier not is active" do
        invalid_supplier = create(:supplier, active: false)

        invalid_stock_batch = build(:stock_batch, supplier: invalid_supplier)

        expect(invalid_stock_batch).to be_invalid
        expect(invalid_stock_batch.errors[:supplier]).to include("must be active")
      end
    end

    context "creation is invalid because nil values" do
      it "ingredient_product is nil" do
        invalid_stock_batch = build(:stock_batch, ingredient_product: nil)

        expect(invalid_stock_batch).to be_invalid
        expect(invalid_stock_batch.errors[:ingredient_product]).to include("can't be blank")
      end

      it "due_date is nil" do
        invalid_stock_batch = build(:stock_batch, due_date: nil)

        expect(invalid_stock_batch).to be_invalid
        expect(invalid_stock_batch.errors[:due_date]).to include("can't be blank")
      end

      it "unit_cost is nil" do
        invalid_stock_batch = build(:stock_batch, unit_cost: nil)

        expect(invalid_stock_batch).to be_invalid
        expect(invalid_stock_batch.errors[:unit_cost]).to include("can't be blank")
      end

      it "received_at is nil" do
        invalid_stock_batch = build(:stock_batch, received_at: nil)

        expect(invalid_stock_batch).to be_invalid
        expect(invalid_stock_batch.errors[:received_at]).to include("can't be blank")
      end

      it "created_by is nil" do
        invalid_stock_batch = build(:stock_batch, created_by: nil)

        expect(invalid_stock_batch).to be_invalid
        expect(invalid_stock_batch.errors[:created_by]).to include("can't be blank")
      end

      it "manufactured_at is nil" do
        invalid_stock_batch = build(:stock_batch, manufactured_at: nil)

        expect(invalid_stock_batch).to be_invalid
        expect(invalid_stock_batch.errors[:manufactured_at]).to include("can't be blank")
      end
    end
  end

  describe "update stock_batch" do
    let!(:stock_batch) { create(:stock_batch) }
    context "when update is valid" do
      it "update observation" do
        expect { stock_batch.update(observation: "new observation") }.to change(stock_batch, :observation).from(stock_batch.observation).to("new observation")
      end
    end

    context "when try update attributes only read" do
      it "update supplier" do
        other_supplier = create(:supplier)

        expect { stock_batch.update(supplier: other_supplier) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update ingredient_product" do
        other_ingredient_product = create(:ingredient_product)

        expect { stock_batch.update(ingredient_product: other_ingredient_product) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update created_by" do
        other_user = create(:user)

        expect { stock_batch.update(created_by: other_user) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update batch_code" do
        expect { stock_batch.update(batch_code: "92348234099812334") }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update due_date" do
        expect { stock_batch.update(due_date: Time.now) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update received_at" do
        expect { stock_batch.update(received_at: Time.now) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update manufactured_at" do
        expect { stock_batch.update(manufactured_at: Time.now) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update unit_cost" do
        expect { stock_batch.update(unit_cost: 4.99) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end
    end
  end
end

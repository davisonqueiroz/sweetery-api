require 'rails_helper'

RSpec.describe StockItem, type: :model do
  describe "create stock_item" do
    let!(:stock_item) { create(:stock_item) }
    context "when creation is sucessfull" do
      it "creates a stock_item" do
        expect(stock_item).to be_valid
      end
      it "creates a stock_item with reserved_quantity greater than 0" do
        stock_item = create(:stock_item, reserved_quantity: 1.0)

        expect(stock_item).to be_valid
      end

      it "creates a stock_item with reserved_quantity equal to  current_quantity" do
        stock_item = create(:stock_item, reserved_quantity: 1.5)

        expect(stock_item).to be_valid
      end

      it "creates a stock_item with reserved_quantity equal to  0" do
        stock_item = create(:stock_item, reserved_quantity: 0)

        expect(stock_item).to be_valid
      end
    end

    context "when creation is invalid" do
      it "initial_quantity less than 0" do
        invalid_stock_item = build(:stock_item, initial_quantity: -1.0)

        expect(invalid_stock_item).to be_invalid
        expect(invalid_stock_item.errors[:initial_quantity]).to include("must be greater than 0")
      end

      it "current_quantity less than 0" do
        invalid_stock_item = build(:stock_item, current_quantity: -1.0)

        expect(invalid_stock_item).to be_invalid
        expect(invalid_stock_item.errors[:current_quantity]).to include("must be greater than or equal to 0")
      end

      it "reserved_quantity less than 0" do
        invalid_stock_item = build(:stock_item, reserved_quantity: -1.0)

        expect(invalid_stock_item).to be_invalid
        expect(invalid_stock_item.errors[:reserved_quantity]).to include("must be greater than or equal to 0")
      end

      it "reserved_quantity greater than current_quantity" do
        invalid_stock_item = build(:stock_item, reserved_quantity: 1.6)

        expect(invalid_stock_item).to be_invalid
        expect(invalid_stock_item.errors[:reserved_quantity]).to include("must be less than or equal to #{stock_item.current_quantity}")
      end

      it "stock_location is unavailable" do
        invalid_stock_location = create(:stock_location, active: false)

        invalid_stock_item = build(:stock_item, stock_location: invalid_stock_location)

        expect(invalid_stock_item).to be_invalid
        expect(invalid_stock_item.errors[:stock_location]).to include("can only in stock location active")
      end
    end

    context "creation is invalid because nil values" do
      it "stock_batch is nil" do
        invalid_stock_item = build(:stock_item, stock_batch: nil)

        expect(invalid_stock_item).to be_invalid
        expect(invalid_stock_item.errors[:stock_batch]).to include("can't be blank")
      end

      it "stock_location is nil" do
        invalid_stock_item = build(:stock_item, stock_location: nil)

        expect(invalid_stock_item).to be_invalid
        expect(invalid_stock_item.errors[:stock_location]).to include("can't be blank")
      end

      it "initial_quantity is nil" do
        invalid_stock_item = build(:stock_item, initial_quantity: nil)

        expect(invalid_stock_item).to be_invalid
        expect(invalid_stock_item.errors[:initial_quantity]).to include("can't be blank")
      end

      it "current_quantity is nil" do
        invalid_stock_item = build(:stock_item, current_quantity: nil)

        expect(invalid_stock_item).to be_invalid
        expect(invalid_stock_item.errors[:current_quantity]).to include("can't be blank", "is not a number")
      end

      it "reserved_quantity is nil" do
        invalid_stock_item = build(:stock_item, reserved_quantity: nil)

        expect(invalid_stock_item).to be_invalid
        expect(invalid_stock_item.errors[:reserved_quantity]).to include("can't be blank", "is not a number")
      end
    end

    context "when the user tries to set status" do
      it "ignores manual status and recalculates in base of quantities" do
        stock_item = create(:stock_item, status: 3)

        expect(stock_item).to be_available
      end
    end
  end

  describe "update stock_item" do
    let!(:stock_item) { create(:stock_item) }
    context "when update is valid" do
      it "update stock_location" do
        new_stock_location = create(:stock_location)

        expect { stock_item.update(stock_location: new_stock_location) }.to change(stock_item, :stock_location).from(stock_item.stock_location).to(new_stock_location)
      end

      it "update current_quantity" do
        expect { stock_item.update(current_quantity: 7.5) }.to change(stock_item, :current_quantity).from(stock_item.current_quantity).to(7.5)
      end

      it "update reserved_quantity" do
        expect { stock_item.update(reserved_quantity: 1.0) }.to change(stock_item, :reserved_quantity).from(stock_item.reserved_quantity).to(1.0)
      end

      it "update status to discarded" do
        expect { stock_item.update(status: 4) }.to change(stock_item, :status).from(stock_item.status).to("discarded")
      end
    end

    context "when status changes automatically" do
      it "sets status to reserved when reserved_quantity equal to current_quantity" do
        stock_item.update!(reserved_quantity: stock_item.current_quantity)

        expect(stock_item.reload).to be_reserved
      end

      it "sets status to partial when reserved_quantity less than current_quantity" do
        stock_item.update!(reserved_quantity: stock_item.current_quantity - 1)

        expect(stock_item.reload).to be_partial
      end

      it "sets status to empty when current_quantity equal to 0" do
        stock_item.update!(current_quantity: 0)

        expect(stock_item.reload).to be_empty
      end
    end

    context "when try update attributes only read" do
      it "update stock_batch" do
        other_stock_batch = create(:stock_batch)

        expect { stock_item.update(stock_batch: other_stock_batch) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update initial_quantity" do
        expect { stock_item.update(initial_quantity: 7.0) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end
    end

    context "when update is invalid to nil" do
      it "update stock_location" do
        stock_item.stock_location = nil

        expect(stock_item).to be_invalid
        expect(stock_item.errors[:stock_location]).to include("can't be blank")
      end

      it "update current_quantity" do
        stock_item.current_quantity = nil

        expect(stock_item).to be_invalid
        expect(stock_item.errors[:current_quantity]).to include("can't be blank")
      end

      it "update reserved_quantity" do
        stock_item.reserved_quantity = nil

        expect(stock_item).to be_invalid
        expect(stock_item.errors[:reserved_quantity]).to include("can't be blank")
      end
    end
  end
end

require 'rails_helper'

RSpec.describe ReservedIngredient, type: :model do
  describe "create reserved_ingredient" do
    let!(:reserved_ingredient) { create(:reserved_ingredient) }
    context "when creation is sucessfull" do
      it "create a reserved_ingredient" do
        expect(reserved_ingredient).to be_valid
      end

      it "create a reserved_ingredient from partial stock_item" do
        stock_item = create(:stock_item, :partial)

        reserved_ingredient = create(:reserved_ingredient, stock_item: stock_item)

        expect(reserved_ingredient).to be_valid
      end

      it "create a reserved_ingredient with quantity total of item" do
        stock_item = create(:stock_item)
        reserved_ingredient = create(:reserved_ingredient, stock_item: stock_item, quantity: stock_item.current_quantity)

        expect(reserved_ingredient).to be_valid
      end

      it "create a reserved_ingredient with canceled_at" do
        reserved_ingredient = create(:reserved_ingredient, status: 2, canceled_at: Time.now)

        expect(reserved_ingredient).to be_valid
      end
    end

    context "when creation is invalid" do
      it "quantity less than 0" do
        invalid_reserved_ingredient = build(:reserved_ingredient, quantity: -1.0)

        expect(invalid_reserved_ingredient).to be_invalid
        expect(invalid_reserved_ingredient.errors[:quantity]).to include("must be greater than 0")
      end

      it "stock_item not reservable" do
        invalid_stock_item = create(:stock_item, :discarded)
        invalid_reserved_ingredient = build(:reserved_ingredient, stock_item: invalid_stock_item)

        expect(invalid_reserved_ingredient).to be_invalid
        expect(invalid_reserved_ingredient.errors[:stock_item]).to include("this item is no available to reserve")
      end

      it "quantity is not available" do
        stock_item = create(:stock_item)
        quantity = stock_item.current_quantity + 3

        invalid_reserved_ingredient = build(:reserved_ingredient, stock_item: stock_item, quantity: quantity)

        expect(invalid_reserved_ingredient).to be_invalid
        expect(invalid_reserved_ingredient.errors[:quantity]).to include("this quantity more than is available")
      end

      it "status is canceled and canceled_at nil" do
        invalid_reserved_ingredient = build(:reserved_ingredient, status: 2)

        expect(invalid_reserved_ingredient).to be_invalid
        expect(invalid_reserved_ingredient.errors[:canceled_at]).to include("can't be blank")
      end

      it "canceled_at present and status different of canceled" do
        invalid_reserved_ingredient = build(:reserved_ingredient, canceled_at: Time.now)

        expect(invalid_reserved_ingredient).to be_invalid
        expect(invalid_reserved_ingredient.errors[:canceled_at]).to include("this item not needs canceled_at")
      end
    end

    context "creation is invalid because nil values" do
      it "stock_item is nil" do
        invalid_reserved_ingredient = build(:reserved_ingredient, stock_item: nil)

        expect(invalid_reserved_ingredient).to be_invalid
        expect(invalid_reserved_ingredient.errors[:stock_item]).to include("can't be blank")
      end

      it "quantity is nil" do
        invalid_reserved_ingredient = build(:reserved_ingredient, quantity: nil)

        expect(invalid_reserved_ingredient).to be_invalid
        expect(invalid_reserved_ingredient.errors[:quantity]).to include("can't be blank")
      end

      it "destiny_id is nil" do
        invalid_reserved_ingredient = build(:reserved_ingredient, destiny_id: nil)

        expect(invalid_reserved_ingredient).to be_invalid
        expect(invalid_reserved_ingredient.errors[:destiny_id]).to include("can't be blank")
      end

      it "destiny_type is nil" do
        invalid_reserved_ingredient = build(:reserved_ingredient, destiny_type: nil)

        expect(invalid_reserved_ingredient).to be_invalid
        expect(invalid_reserved_ingredient.errors[:destiny_type]).to include("can't be blank")
      end

      it "status is nil" do
        invalid_reserved_ingredient = build(:reserved_ingredient, status: nil)

        expect(invalid_reserved_ingredient).to be_invalid
        expect(invalid_reserved_ingredient.errors[:status]).to include("can't be blank")
      end

      it "expires_at is nil" do
        invalid_reserved_ingredient = build(:reserved_ingredient, expires_at: nil)

        expect(invalid_reserved_ingredient).to be_invalid
        expect(invalid_reserved_ingredient.errors[:expires_at]).to include("can't be blank")
      end

      it "created_by is nil" do
        invalid_reserved_ingredient = build(:reserved_ingredient, created_by: nil)

        expect(invalid_reserved_ingredient).to be_invalid
        expect(invalid_reserved_ingredient.errors[:created_by]).to include("can't be blank")
      end
    end
  end

  describe "update reserved_ingredient" do
    let!(:reserved_ingredient) { create(:reserved_ingredient) }
    context "when update is valid" do
      it "update status" do
        expect { reserved_ingredient.update(status: 1) }.to change(reserved_ingredient, :status).from(reserved_ingredient.status).to("consumed")
      end

      it "update expires_at" do
        new_expires_at = Time.zone.parse("2026-06-24 16:19:22.000Z")

        expect { reserved_ingredient.update(expires_at: new_expires_at) }.to change(reserved_ingredient, :expires_at).from(reserved_ingredient.expires_at).to(new_expires_at)
      end

      it "update canceled_at with status canceled" do
        new_canceled_at = Time.zone.parse("2026-06-24 16:19:22.000Z")

        expect { reserved_ingredient.update(status: 2, canceled_at: new_canceled_at) }.to change(reserved_ingredient, :canceled_at).from(reserved_ingredient.canceled_at).to(new_canceled_at)
      end
    end

    context "when try update attributes only read" do
      it "update stock_item" do
        other_stock_item = create(:stock_item)

        expect { reserved_ingredient.update(stock_item: other_stock_item) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update destiny" do
        other_stock_item = create(:stock_item)

        expect { reserved_ingredient.update(destiny: other_stock_item) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update created_by" do
        other_user = create(:user)

        expect { reserved_ingredient.update(created_by: other_user) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update destiny_type" do
        expect { reserved_ingredient.update(destiny_type: "OtherDestiny") }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update quantity" do
        expect { reserved_ingredient.update(quantity: 5.0) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end
    end

    context "when update is invalid to nil" do
      it "update expires_at" do
        reserved_ingredient.expires_at = nil

        expect(reserved_ingredient).to be_invalid
        expect(reserved_ingredient.errors[:expires_at]).to include("can't be blank")
      end

      it "update status" do
        reserved_ingredient.status = nil

        expect(reserved_ingredient).to be_invalid
        expect(reserved_ingredient.errors[:status]).to include("can't be blank")
      end
    end

    context "when update is invalid" do
      it "update status to invalid value" do
        invalid_status = 9

       expect { reserved_ingredient.update(status: invalid_status) }.to raise_error(ArgumentError, "'#{invalid_status}' is not a valid status")
      end
    end
  end
end

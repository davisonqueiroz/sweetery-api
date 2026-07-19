require 'rails_helper'

RSpec.describe StockLocation, type: :model do
  describe "create stock_location_types" do
    let!(:stock_location) { create(:stock_location) }
    context "when creation is sucesfull" do
      it "create stock_location" do
        expect(stock_location).to be_valid
      end

      it "name in uppercase" do
        stock_location = create(:stock_location, name: "STOCK")

        expect(stock_location).to be_valid
        expect(stock_location.name).to match("stock")
      end

      it "active is false" do
        stock_location = create(:stock_location, active: false)

        expect(stock_location).to be_valid
      end

      it "is_sellable is true" do
        stock_location = create(:stock_location, is_sellable: true)

        expect(stock_location).to be_valid
      end
    end

    context "when creation is invalid" do
      it "name with stock_location_type already exists" do
        invalid_stock_location = build(:stock_location, name: stock_location.name, stock_location_type: stock_location.stock_location_type)

        expect(invalid_stock_location).to be_invalid
        expect(invalid_stock_location.errors[:name]).to include("has already been taken")
      end
      it "name in upercase with stock_location_type already exists" do
        invalid_stock_location = build(:stock_location, name: stock_location.name.upcase, stock_location_type: stock_location.stock_location_type)

        expect(invalid_stock_location).to be_invalid
        expect(invalid_stock_location.errors[:name]).to include("has already been taken")
      end

      it "active is invalid" do
        invalid_stock_location = build(:stock_location, active: nil)

        expect(invalid_stock_location).to be_invalid
        expect(invalid_stock_location.errors[:active]).to include("is not included in the list")
      end

      it "is_sellable is invalid" do
        invalid_stock_location = build(:stock_location, is_sellable: nil)

        expect(invalid_stock_location).to be_invalid
        expect(invalid_stock_location.errors[:is_sellable]).to include("is not included in the list")
      end
    end

    context "when have nil value in required attributes" do
      it "name is nil" do
        invalid_stock_location = build(:stock_location, name: nil)

        expect(invalid_stock_location).to be_invalid
        expect(invalid_stock_location.errors[:name]).to include("can't be blank")
      end

      it "stock_location_type is nil" do
        invalid_stock_location = build(:stock_location, stock_location_type: nil)

        expect(invalid_stock_location).to be_invalid
        expect(invalid_stock_location.errors[:stock_location_type]).to include("can't be blank")
      end
    end
  end

  describe "update stock_location" do
    let!(:stock_location) { create(:stock_location) }
    context "when update is valid" do
      it "update active" do
        expect { stock_location.update(active: false) }.to change(stock_location, :active).from(true).to(false)
      end
      it "update is_sellable" do
        expect { stock_location.update(is_sellable: true) }.to change(stock_location, :is_sellable).from(false).to(true)
      end
    end

    context "attempt to update readable attributes" do
      it "update name" do
        expect { stock_location.update(name: "other_value") }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update stock_location_type" do
        stock_location_type = create(:stock_location_type)
        expect { stock_location.update(stock_location_type: stock_location_type) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end
    end
  end
end

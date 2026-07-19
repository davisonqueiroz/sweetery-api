require 'rails_helper'

RSpec.describe StockLocationType, type: :model do
  describe "create stock_location_types" do
    let!(:stock_location_type) { create(:stock_location_type) }
    context "when creation is sucesfull" do
      it "create stock_location_type" do
        expect(stock_location_type).to be_valid
      end

      it "name in uppercase" do
        stock_location_type = create(:stock_location_type, name: "RACK")

        expect(stock_location_type).to be_valid
        expect(stock_location_type.name).to match("rack")
      end

      it "active is false" do
        stock_location_type = create(:stock_location_type, active: false)

        expect(stock_location_type).to be_valid
      end
    end

    context "when creation is invalid" do
      it "name already exists" do
        invalid_stock_loc_type = build(:stock_location_type, name: stock_location_type.name)

        expect(invalid_stock_loc_type).to be_invalid
        expect(invalid_stock_loc_type.errors[:name]).to include("has already been taken")
      end

      it "name already exists in downcase" do
        invalid_stock_loc_type = build(:stock_location_type, name: stock_location_type.name.upcase)

        expect(invalid_stock_loc_type).to be_invalid
        expect(invalid_stock_loc_type.errors[:name]).to include("has already been taken")
      end

      it "active is invalid" do
        invalid_stock_loc_type = build(:stock_location_type, active: nil)

        expect(invalid_stock_loc_type).to be_invalid
        expect(invalid_stock_loc_type.errors[:active]).to include("is not included in the list")
      end
    end

    context "when have nil value in required attributes" do
      it "name is nil" do
        invalid_stock_loc_type = build(:stock_location_type, name: nil)

        expect(invalid_stock_loc_type).to be_invalid
        expect(invalid_stock_loc_type.errors[:name]).to include("can't be blank")
      end

      it "created_by is nil" do
        invalid_stock_loc_type = build(:stock_location_type, created_by: nil)

        expect(invalid_stock_loc_type).to be_invalid
        expect(invalid_stock_loc_type.errors[:created_by]).to include("can't be blank")
      end
    end
  end

  describe "update stock_location_type" do
    let!(:stock_location_type) { create(:stock_location_type) }
    context "when update is valid" do
      it "update active" do
        expect { stock_location_type.update(active: false) }.to change(stock_location_type, :active).from(true).to(false)
      end
    end

    context "attempt to update readable attributes" do
      it "update name" do
        expect { stock_location_type.update(name: "other_value") }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update created_by" do
        user = create(:user)
        expect { stock_location_type.update(created_by: user) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end
    end
  end
end

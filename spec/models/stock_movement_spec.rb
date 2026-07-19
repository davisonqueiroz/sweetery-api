require 'rails_helper'

RSpec.describe StockMovement, type: :model do
  describe "create stock_movement" do
    let!(:stock_movement) { create(:stock_movement) }
    context "when creation is sucessfull" do
      it "create a stock_movement" do
        expect(stock_movement).to be_valid
      end

      it "create a stock_movement with previous_quantity equal 0" do
        stock_movement = create(:stock_movement,
                quantity: 2.0,
                previous_quantity: 0.0,
                resulting_quantity: 2.0)

        expect(stock_movement).to be_valid
      end

      it "create a stock_movement with resulting_quantity equal 0" do
        stock_movement = create(:stock_movement,
                :inventory_adjustment,
                quantity: 2.0,
                previous_quantity: 2.0,
                resulting_quantity: 0.0)

        expect(stock_movement).to be_valid
      end

      shared_examples "validate movement_type for traits" do |traits|
        traits.each do |trait|
          it "is valid for #{trait}" do
          stock_movement = create(:stock_movement, trait)

          expect(stock_movement).to be_valid
          end
        end
      end
      include_examples "validate movement_type for traits", %i[reserve reserve_release consumption discard inventory_adjustment reversion transfer]
    end

    context "when creation is invalid" do
      it "resulting_quantity this has nothing to do with addition or subtraction of quantity and previous_quantity" do
        invalid_stock_movement = build(:stock_movement,
                                        :reserve,
                                        resulting_quantity: 10.0)

        expect(invalid_stock_movement).to be_invalid
        expect(invalid_stock_movement.errors[:resulting_quantity]).to include("invalid values from resulting_quantity")
      end

      it "reversal_movement is present and movement_type not is reversion" do
        invalid_stock_movement = build(:stock_movement,
                                        :reversion,
                                        movement_type: 0)

        expect(invalid_stock_movement).to be_invalid
        expect(invalid_stock_movement.errors[:reversal_movement]).to include("this movement not is reversion")
      end

      it "movement_type is reversion and reversal_movement is nil" do
        invalid_stock_movement = build(:stock_movement,
                                        :reversion,
                                        reversal_movement: nil)

        expect(invalid_stock_movement).to be_invalid
        expect(invalid_stock_movement.errors[:reversal_movement]).to include("can't be blank")
      end

      shared_examples "invalid values for this movement_type" do |entry_traits, deduction_traits|
        entry_traits.each do |trait|
          it "entry operation and values not compatible" do
            invalid_stock_movement = build(:stock_movement,
                                          trait,
                                          resulting_quantity: 2.5)

            expect(invalid_stock_movement).to be_invalid
            expect(invalid_stock_movement.errors[:movement_type]).to include("this type of operation is not eligible for inventory entry")
          end
        end

        deduction_traits.each do |trait|
          it "deduction operation and values not compatible" do
            invalid_stock_movement = build(:stock_movement,
                                          trait,
                                          resulting_quantity: 0.0)

            expect(invalid_stock_movement).to be_invalid
            expect(invalid_stock_movement.errors[:movement_type]).to include("this type of operation is not eligible for inventory deduction")
          end
        end
      end
      include_examples "invalid values for this movement_type", %i[reserve consumption discard], %i[entry reserve_release]

      shared_examples "validates decimal attribute format" do |attrs|
        attrs.each do |attr|
          it "#{attr} is not number" do
            invalid_stock_movement = build(:stock_movement, attr => "other_value")

            expect(invalid_stock_movement).to be_invalid
            expect(invalid_stock_movement.errors[attr]).to include("is not a number")
          end
        end
      end
      include_examples "validates decimal attribute format", %i[ quantity previous_quantity resulting_quantity unit_cost ]
    end

    context "creation is invalid because nil values" do
      it "stock_item is nil" do
        stock_location = create(:stock_location)
        invalid_stock_movement = build(:stock_movement, stock_item: nil, stock_location: stock_location)

        expect(invalid_stock_movement).to be_invalid
        expect(invalid_stock_movement.errors[:stock_item]).to include("can't be blank")
      end

      shared_examples "rejects nil required attributes" do |attrs|
        attrs.each do |attr|
          it "#{attr} is nil" do
            invalid_stock_movement = build(:stock_movement, attr => nil)

            expect(invalid_stock_movement).to be_invalid
            expect(invalid_stock_movement.errors[attr]).to include("can't be blank")
          end
        end
      end
      include_examples "rejects nil required attributes", %i[
                                                              stock_location movement_type quantity previous_quantity
                                                              resulting_quantity unit_cost destiny created_by
                                                            ]
    end
  end
  describe "update stock_movement" do
    let!(:stock_movement) { create(:stock_movement) }
    shared_examples "raises readonly error on update" do |attrs|
      attrs.each do |attr|
        it "update #{attr}" do
          expect { stock_movement.update(attr.to_sym => "test") }.to raise_error(ActiveRecord::ReadonlyAttributeError)
        end
      end
    end
    include_examples "raises readonly error on update", %i[movement_type quantity previous_quantity resulting_quantity unit_cost]
  end
end

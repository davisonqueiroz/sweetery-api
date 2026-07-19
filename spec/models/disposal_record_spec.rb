require 'rails_helper'

RSpec.describe DisposalRecord, type: :model do
  describe "create disposal_record" do
    let!(:disposal_record) { create(:disposal_record) }
    context "when creation is sucessfull" do
      it "create a disposal_record" do
        expect(disposal_record).to be_valid
      end

      it "create a disposal_record with record_type intermediate_product" do
        disposal_record = create(:disposal_record, record_type: 1)

        expect(disposal_record).to be_valid
      end

      it "create a disposal_record with record_type final_product" do
        disposal_record = create(:disposal_record, record_type: 2)

        expect(disposal_record).to be_valid
      end

      it "create a disposal_record with record_type display_case" do
        disposal_record = create(:disposal_record, record_type: 3)

        expect(disposal_record).to be_valid
      end
    end

    context "when creation is invalid" do
      it "quantity equal 0" do
        invalid_disposal_record = build(:disposal_record, quantity: 0)

        expect(invalid_disposal_record).to be_invalid
        expect(invalid_disposal_record.errors[:quantity]).to include("must be greater than 0")
      end

      it "quantity less than 0" do
        invalid_disposal_record = build(:disposal_record, quantity: -1.0)

        expect(invalid_disposal_record).to be_invalid
        expect(invalid_disposal_record.errors[:quantity]).to include("must be greater than 0")
      end

      it "estimated_value equal 0" do
        invalid_disposal_record = build(:disposal_record, estimated_value: 0)

        expect(invalid_disposal_record).to be_invalid
        expect(invalid_disposal_record.errors[:estimated_value]).to include("must be greater than 0")
      end

      it "estimated_value less than 0" do
        invalid_disposal_record = build(:disposal_record, estimated_value: -1.0)

        expect(invalid_disposal_record).to be_invalid
        expect(invalid_disposal_record.errors[:estimated_value]).to include("must be greater than 0")
      end
    end

    context "when decimal attributes are not numericaly" do
      it "quantity is not number" do
        invalid_disposal_record = build(:disposal_record, quantity: "other_value")

        expect(invalid_disposal_record).to be_invalid
        expect(invalid_disposal_record.errors[:quantity]).to include("is not a number")
      end

      it "estimated_value is not number" do
        invalid_disposal_record = build(:disposal_record, estimated_value: "other_value")

        expect(invalid_disposal_record).to be_invalid
        expect(invalid_disposal_record.errors[:estimated_value]).to include("is not a number")
      end
    end

    context "creation is invalid because nil values" do
      it "measurement_unit is nil" do
        invalid_disposal_record = build(:disposal_record, measurement_unit: nil)

        expect(invalid_disposal_record).to be_invalid
        expect(invalid_disposal_record.errors[:measurement_unit]).to include("can't be blank")
      end

      it "disposal_reason is nil" do
        invalid_disposal_record = build(:disposal_record, disposal_reason: nil)

        expect(invalid_disposal_record).to be_invalid
        expect(invalid_disposal_record.errors[:disposal_reason]).to include("can't be blank")
      end

      it "estimated_value is nil" do
        invalid_disposal_record = build(:disposal_record, estimated_value: nil)

        expect(invalid_disposal_record).to be_invalid
        expect(invalid_disposal_record.errors[:estimated_value]).to include("can't be blank")
      end

      it "created_by is nil" do
        invalid_disposal_record = build(:disposal_record, created_by: nil)

        expect(invalid_disposal_record).to be_invalid
        expect(invalid_disposal_record.errors[:created_by]).to include("can't be blank")
      end

      it "quantity is nil" do
        invalid_disposal_record = build(:disposal_record, quantity: nil)

        expect(invalid_disposal_record).to be_invalid
        expect(invalid_disposal_record.errors[:quantity]).to include("can't be blank")
      end

      it "origin is nil" do
        invalid_disposal_record = build(:disposal_record, origin: nil)

        expect(invalid_disposal_record).to be_invalid
        expect(invalid_disposal_record.errors[:origin]).to include("can't be blank")
      end
    end
  end

  describe "update disposal_record" do
    let!(:disposal_record) { create(:disposal_record) }
    context "when try update attributes only read" do
      it "update origin" do
        other_origin = create(:stock_item)

        expect { disposal_record.update(origin: other_origin) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update measurement_unit" do
        other_measurement_unit = create(:measurement_unit)

        expect { disposal_record.update(measurement_unit: other_measurement_unit) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update disposal_reason" do
        other_disposal_reason = create(:disposal_reason)

        expect { disposal_record.update(disposal_reason: other_disposal_reason) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update user" do
        other_user = create(:user)

        expect { disposal_record.update(created_by: other_user) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update quantity" do
        expect { disposal_record.update(quantity: 12.35) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end
    end
  end
end

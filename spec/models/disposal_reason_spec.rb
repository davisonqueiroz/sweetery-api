require 'rails_helper'

RSpec.describe DisposalReason, type: :model do
  describe "create disposal_reason" do
    let!(:disposal_reason) { create(:disposal_reason) }
    context "when creation is sucesfull" do
      it "create a disposal_reason" do
          expect(disposal_reason).to be_valid
      end

      it "name in uppercase" do
        disposal_reason = create(:disposal_reason, name: "DAMAGED")

        expect(disposal_reason).to be_valid
        expect(disposal_reason.name).to match("damaged")
      end

      it "active is false" do
        disposal_reason = create(:disposal_reason, active: false)

        expect(disposal_reason).to be_valid
      end
    end

    context "when creation is invalid" do
      it "name already exists" do
        invalid_disposal_reason = build(:disposal_reason, name: disposal_reason.name)

        expect(invalid_disposal_reason).to be_invalid
        expect(invalid_disposal_reason.errors[:name]).to include("has already been taken")
      end

      it "name already exists in downcase" do
        invalid_disposal_reason = build(:disposal_reason, name: disposal_reason.name.upcase)

        expect(invalid_disposal_reason).to be_invalid
        expect(invalid_disposal_reason.errors[:name]).to include("has already been taken")
      end

      it "active is invalid" do
        invalid_disposal_reason = build(:disposal_reason, active: "")

        expect(invalid_disposal_reason).to be_invalid
        expect(invalid_disposal_reason.errors[:active]).to include("is not included in the list")
      end
    end

    context "when have nil value in required attributes" do
      it "name is nil" do
        invalid_disposal_reason = build(:disposal_reason, name: nil)

        expect(invalid_disposal_reason).to be_invalid
        expect(invalid_disposal_reason.errors[:name]).to include("can't be blank")
      end

      it "created_by is nil" do
        invalid_disposal_reason = build(:disposal_reason, created_by: nil)

        expect(invalid_disposal_reason).to be_invalid
        expect(invalid_disposal_reason.errors[:created_by]).to include("can't be blank")
      end

      it "active is nil" do
        invalid_disposal_reason = build(:disposal_reason, active: nil)

        expect(invalid_disposal_reason).to be_invalid
        expect(invalid_disposal_reason.errors[:active]).to include("is not included in the list")
      end
    end
  end

  describe "update disposal_reason" do
    let!(:disposal_reason) { create(:disposal_reason) }
    context "when update is valid" do
      it "update active" do
        expect { disposal_reason.update(active: false) }.to change(disposal_reason, :active).from(true).to(false)
      end
    end

    context "attempt to update readable attributes" do
      it "update name" do
        expect { disposal_reason.update(name: "other_value") }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end

      it "update created_by" do
        user = create(:user)
        expect { disposal_reason.update(created_by: user) }.to raise_error(ActiveRecord::ReadonlyAttributeError)
      end
    end
  end
end

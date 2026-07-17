require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'validations' do
    subject { create(:user) }

    it { should validate_presence_of(:name) }
    it { should validate_presence_of(:email) }
    it { should validate_uniqueness_of(:email) }
  end

  describe "associations" do
    it { should have_many(:stories).dependent(:destroy) }
  end

  describe "authentication" do
    it "has a secure password" do
      user = create(:user, password: "password123")
      expect(user.authenticate("password123")).to eq(user)
      expect(user.authenticate("wrongpassword")).to be false
    end
  end
end

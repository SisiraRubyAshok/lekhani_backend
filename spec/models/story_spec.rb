require 'rails_helper'

RSpec.describe Story, type: :model do
  describe "validations" do
    it { should validate_presence_of(:title) }
    it { should validate_presence_of(:genre) }
  end

  describe "associations" do
    it { should belong_to(:user) }
     it { should have_many(:chapters).dependent(:destroy) }
  end

  describe "enum" do
    it { should define_enum_for(:status).with_values(draft: 0, published: 1) }
  end

  describe 'default status' do
    it 'defaults to draft when created' do
      story = create(:story)
      expect(story.status).to eq('draft')
    end
  end
end

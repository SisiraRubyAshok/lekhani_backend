require 'rails_helper'

RSpec.describe Chapter, type: :model do
  describe 'associations' do
    it { should belong_to(:story) }
  end
  describe "validations" do
    subject { create(:chapter) }
    it { should validate_presence_of(:title) }
    it { should validate_presence_of(:position) }
    it { should validate_presence_of(:content) }
    it { should validate_uniqueness_of(:position).scoped_to(:story_id) }
  end
  describe '#published?' do
    it 'returns false when published_at is nil' do
      chapter = build(:chapter, published_at: nil)
      expect(chapter.published?).to be false
    end

    it 'returns true when published_at is set' do
      chapter = build(:chapter, published_at: Time.current)
      expect(chapter.published?).to be true
    end
  end

  describe '.ordered' do
    it 'returns chapters sorted by position' do
      story = create(:story)
      chapter3 = create(:chapter, story: story, position: 3)
      chapter1 = create(:chapter, story: story, position: 1)
      chapter2 = create(:chapter, story: story, position: 2)

      expect(story.chapters.ordered).to eq([ chapter1, chapter2, chapter3 ])
    end
  end
end

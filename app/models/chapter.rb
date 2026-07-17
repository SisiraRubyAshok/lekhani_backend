class Chapter < ApplicationRecord
  belongs_to :story
  validates :title, presence: true
  validates :content, presence: true
  validates :position, presence: true, uniqueness: { scope: :story_id }

  scope :published, -> { where.not(published_at: nil) }
  scope :ordered, -> { order(:position) }

  def published?
    published_at.present?
  end
end

class Story < ApplicationRecord
  belongs_to :user
  has_many :chapters, dependent: :destroy
  enum :status, {
    draft: 0,
    published: 1
  }

  validates :title, presence: true
  validates :genre, presence: true

  scope :published, -> { where(status: :published) }
end

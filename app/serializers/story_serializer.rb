class StorySerializer < ActiveModel::Serializer
  attributes :id, :title, :description, :genre, :status, :created_at
  belongs_to :user
  has_many :chapters
end

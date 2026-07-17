class ChapterSerializer < ActiveModel::Serializer
  attributes :id, :title, :content, :position, :published_at
end

FactoryBot.define do
  factory :chapter do
    title { Faker::Lorem.sentence(word_count: 3)  }
    content { Faker::Lorem.paragraphs(number: 5).join("\n\n") }
    sequence(:position) { |n| n }
    story
    published_at { nil }
  end
end

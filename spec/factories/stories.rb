# spec/factories/stories.rb
FactoryBot.define do
  factory :story do
    title { Faker::Book.title }
    description { Faker::Lorem.paragraph }
    genre { %w[Romance Thriller Fantasy Drama].sample }
    status { :draft }
    user
  end
end

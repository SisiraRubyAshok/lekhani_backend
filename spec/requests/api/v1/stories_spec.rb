# spec/requests/api/v1/stories_spec.rb
require 'rails_helper'

RSpec.describe 'Api::V1::Stories', type: :request do
  let(:user) { create(:user) }

  describe 'GET /api/v1/stories' do
    it 'returns only published stories' do
      create(:story, user: user, status: :published)
      create(:story, user: user, status: :draft)

      get '/api/v1/stories'

      json = JSON.parse(response.body)
      expect(response).to have_http_status(:ok)
      expect(json.length).to eq(1)
    end
  end

  describe 'GET /api/v1/stories/:id' do
    it 'returns a single story' do
      story = create(:story, user: user)

      get "/api/v1/stories/#{story.id}"

      json = JSON.parse(response.body)
      expect(response).to have_http_status(:ok)
      expect(json['id']).to eq(story.id)
    end

    it 'returns 404 for a non-existent story' do
      get '/api/v1/stories/999999'

      expect(response).to have_http_status(:not_found)
    end
  end

  describe 'POST /api/v1/stories' do
    it 'creates a story with valid params' do
      params = { story: { title: 'My Story', description: 'desc', genre: 'Drama', user_id: user.id } }

      post '/api/v1/stories', params: params

      expect(response).to have_http_status(:created)
      expect(Story.count).to eq(1)
    end

    it 'returns errors with invalid params' do
      params = { story: { title: '', genre: '', user_id: user.id } }

      post '/api/v1/stories', params: params

      expect(response).to have_http_status(:unprocessable_content)
    end
  end

  describe 'PATCH /api/v1/stories/:id' do
    it 'updates the story' do
      story = create(:story, user: user, title: 'Old Title')

      patch "/api/v1/stories/#{story.id}", params: { story: { title: 'New Title' } }

      expect(response).to have_http_status(:ok)
      expect(story.reload.title).to eq('New Title')
    end
  end

  describe 'DELETE /api/v1/stories/:id' do
    it 'deletes the story' do
      story = create(:story, user: user)

      delete "/api/v1/stories/#{story.id}"

      expect(response).to have_http_status(:no_content)
      expect(Story.exists?(story.id)).to be false
    end
  end
end

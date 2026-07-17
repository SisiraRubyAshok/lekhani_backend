# spec/requests/api/v1/chapters_spec.rb
require 'rails_helper'

RSpec.describe 'Api::V1::Chapters', type: :request do
  let(:user) { create(:user) }
  let(:story) { create(:story, user: user) }

  describe 'GET /api/v1/stories/:story_id/chapters' do
    it 'returns chapters ordered by position' do
      create(:chapter, story: story, position: 2)
      create(:chapter, story: story, position: 1)

      get "/api/v1/stories/#{story.id}/chapters"

      json = JSON.parse(response.body)
      expect(response).to have_http_status(:ok)
      expect(json.map { |c| c['position'] }).to eq([ 1, 2 ])
    end
  end

  describe 'GET /api/v1/stories/:story_id/chapters/:id' do
    it 'returns a single chapter' do
      chapter = create(:chapter, story: story)

      get "/api/v1/stories/#{story.id}/chapters/#{chapter.id}"

      json = JSON.parse(response.body)
      expect(response).to have_http_status(:ok)
      expect(json['id']).to eq(chapter.id)
    end

    it 'returns 404 if the chapter belongs to a different story' do
      other_story = create(:story, user: user)
      chapter = create(:chapter, story: other_story)

      get "/api/v1/stories/#{story.id}/chapters/#{chapter.id}"

      expect(response).to have_http_status(:not_found)
    end
  end

  describe 'POST /api/v1/stories/:story_id/chapters' do
    it 'creates a chapter under the story' do
      params = { chapter: { title: 'Ch 1', content: 'Once upon a time', position: 1 } }

      post "/api/v1/stories/#{story.id}/chapters", params: params

      expect(response).to have_http_status(:created)
      expect(story.chapters.count).to eq(1)
    end

    it 'returns errors when position is duplicated within the same story' do
      create(:chapter, story: story, position: 1)
      params = { chapter: { title: 'Ch 2', content: 'text', position: 1 } }

      post "/api/v1/stories/#{story.id}/chapters", params: params

      expect(response).to have_http_status(:unprocessable_content)
    end
  end

  describe 'PATCH /api/v1/stories/:story_id/chapters/:id' do
    it 'updates the chapter' do
      chapter = create(:chapter, story: story, title: 'Draft title')

      patch "/api/v1/stories/#{story.id}/chapters/#{chapter.id}", params: { chapter: { title: 'Final title' } }

      expect(response).to have_http_status(:ok)
      expect(chapter.reload.title).to eq('Final title')
    end
  end

  describe 'DELETE /api/v1/stories/:story_id/chapters/:id' do
    it 'deletes the chapter' do
      chapter = create(:chapter, story: story)

      delete "/api/v1/stories/#{story.id}/chapters/#{chapter.id}"

      expect(response).to have_http_status(:no_content)
      expect(Chapter.exists?(chapter.id)).to be false
    end
  end
end

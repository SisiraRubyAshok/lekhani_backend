# app/controllers/api/v1/stories_controller.rb
module Api
  module V1
    class StoriesController < ApplicationController
      before_action :set_story, only: [ :show, :update, :destroy ]

      def index
        stories = Story.published
        render json: stories
      end

      def show
        render json: @story
      end

      def create
        story = Story.new(story_params)
        if story.save
          render json: story, status: :created
        else
          render json: { errors: story.errors.full_messages }, status: :unprocessable_content
        end
      end

      def update
        if @story.update(story_params)
          render json: @story
        else
          render json: { errors: @story.errors.full_messages }, status: :unprocessable_content
        end
      end

      def destroy
        @story.destroy
        head :no_content
      end

      private

      def set_story
        @story = Story.find(params[:id])
      end

      def story_params
        params.require(:story).permit(:title, :description, :genre, :status, :user_id)
      end
    end
  end
end

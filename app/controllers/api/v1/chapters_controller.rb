# app/controllers/api/v1/chapters_controller.rb
module Api
  module V1
    class ChaptersController < ApplicationController
      before_action :set_story
      before_action :set_chapter, only: [ :show, :update, :destroy ]

      def index
        render json: @story.chapters.ordered
      end

      def show
        render json: @chapter
      end

      def create
        chapter = @story.chapters.new(chapter_params)
        if chapter.save
          render json: chapter, status: :created
        else
          render json: { errors: chapter.errors.full_messages }, status: :unprocessable_content
        end
      end

      def update
        if @chapter.update(chapter_params)
          render json: @chapter
        else
          render json: { errors: @chapter.errors.full_messages }, status: :unprocessable_content
        end
      end

      def destroy
        @chapter.destroy
        head :no_content
      end

      private

      def set_story
        @story = Story.find(params[:story_id])
      end

      def set_chapter
        @chapter = @story.chapters.find(params[:id])
      end

      def chapter_params
        params.require(:chapter).permit(:title, :content, :position, :published_at)
      end
    end
  end
end

module Api
  module V1
    class CommentsController < ApplicationController
      before_action :authenticate_user!
      before_action :set_post

      def index
        comments = @post.comments
                        .includes(:user)
                        .order(created_at: :asc)
        render json: comments.map { |c| serialize_comment(c) }
      end

      def create
        comment = @post.comments.build(
          body: params.dig(:comment, :body),
          user: current_user
        )

        if comment.save
          render json: serialize_comment(comment), status: :created
        else
          render json: { errors: comment.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        comment = current_user.comments.find_by(id: params[:id], post: @post)

        if comment
          comment.destroy
          render json: { message: 'Comment deleted' }
        else
          render json: { error: 'Not found' }, status: :not_found
        end
      end

      private

      def set_post
        @post = Post.find(params[:post_id])
      end

      def serialize_comment(comment)
        {
          id: comment.id,
          body: comment.body,
          created_at: comment.created_at,
          user: {
            id: comment.user.id,
            username: comment.user.username
          }
        }
      end
    end
  end
end

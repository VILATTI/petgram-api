module Api
  module V1
    class PostsController < ApplicationController
      before_action :authenticate_user!

      def index
        followed_ids = current_user.following.pluck(:id)
        user_ids = followed_ids + [current_user.id]

        posts = Post.where(user_id: user_ids)
                    .includes(:user, :likes, :comments, image_attachment: :blob)
                    .order(created_at: :desc)
                    .page(params[:page])
                    .per(10)

        render json: {
          posts: posts.map { |post| serialize_post(post) },
          meta: {
            current_page: posts.current_page,
            total_pages: posts.total_pages,
            has_next: !posts.last_page?
          }
        }
      end

      def explore
        posts = Post.includes(:user, :likes, :comments, image_attachment: :blob)
                    .order(created_at: :desc)
                    .page(params[:page])
                    .per(12)

        render json: {
          posts: posts.map { |post| serialize_post(post) },
          meta: {
            current_page: posts.current_page,
            total_pages: posts.total_pages,
            has_next: !posts.last_page?
          }
        }
      end

      def create
        post = current_user.posts.build(post_params)
        if post.save
          render json: serialize_post(post), status: :created
        else
          render json: { errors: post.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        post = current_user.posts.find(params[:id])
        post.destroy
        render json: { message: 'Post deleted' }
      end

      private

      def post_params
        params.require(:post).permit(:caption, :image)
      end

      def serialize_post(post)
        {
          id: post.id,
          caption: post.caption,
          created_at: post.created_at,
          likes_count: post.likes.size,
          comments_count: post.comments.size,
          liked_by_current_user: post.likes.any? { |l| l.user_id == current_user.id },
          image_url: post.image.attached? ? url_for(post.image) : nil,
          user: {
            id: post.user.id,
            username: post.user.username
          }
        }
      end
    end
  end
end

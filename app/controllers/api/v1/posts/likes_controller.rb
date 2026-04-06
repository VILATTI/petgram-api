module Api
  module V1
    module Posts
      class LikesController < ApplicationController
        before_action :authenticate_user!

        def create
          post = Post.find(params[:post_id])
          like = current_user.likes.find_or_initialize_by(post: post)

          if like.new_record? && like.save
            render json: { liked: true, likes_count: post.likes.count }, status: :created
          else
            render json: { error: 'Already liked' }, status: :unprocessable_entity
          end
        end

        def destroy
          post = Post.find(params[:post_id])
          like = current_user.likes.find_by(post: post)

          if like
            like.destroy
            render json: { liked: false, likes_count: post.likes.count }
          else
            render json: { error: 'Not liked' }, status: :not_found
          end
        end
      end
    end
  end
end

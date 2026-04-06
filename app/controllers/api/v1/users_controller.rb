module Api
  module V1
    class UsersController < ApplicationController
      before_action :authenticate_user!

      def me
        render json: profile_json(current_user)
      end

      def show
        user = User.find(params[:id])
        render json: profile_json(user)
      end

      def search
        query = params[:q].to_s.strip
        return render json: [] if query.blank?

        users = User.where("username ILIKE ?", "%#{query}%")
                    .where.not(id: current_user.id)
                    .limit(20)

        render json: users.map { |u|
          {
            id: u.id,
            username: u.username,
            posts_count: u.posts.count,
            followers_count: u.followers.count,
            is_following: current_user.following.include?(u)
          }
        }
      end

      private

      def profile_json(user)
        posts = user.posts.includes(image_attachment: :blob).order(created_at: :desc)

        {
          id: user.id,
          username: user.username,
          email: user.email,
          posts_count: posts.count,
          followers_count: user.followers.count,
          following_count: user.following.count,
          is_following: current_user.following.include?(user),
          posts: posts.map do |post|
            {
              id: post.id,
              caption: post.caption,
              likes_count: post.likes.count,
              image_url: post.image.attached? ? url_for(post.image) : nil,
              created_at: post.created_at
            }
          end
        }
      end
    end
  end
end

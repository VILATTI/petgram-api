module Api
  module V1
    module Users
      class FollowsController < ApplicationController
        before_action :authenticate_user!

        def create
          user = User.find(params[:user_id])

          if user == current_user
            render json: { error: "Can't follow yourself" }, status: :unprocessable_entity
            return
          end

          follow = current_user.follows_as_follower.find_or_initialize_by(followed: user)

          if follow.new_record? && follow.save
            render json: { following: true, followers_count: user.followers.count }, status: :created
          else
            render json: { error: 'Already following' }, status: :unprocessable_entity
          end
        end

        def destroy
          user = User.find(params[:user_id])
          follow = current_user.follows_as_follower.find_by(followed: user)

          if follow
            follow.destroy
            render json: { following: false, followers_count: user.followers.count }
          else
            render json: { error: 'Not following' }, status: :not_found
          end
        end
      end
    end
  end
end

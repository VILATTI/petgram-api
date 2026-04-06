module Api
  module V1
    class NotificationsController < ApplicationController
      before_action :authenticate_user!

      def index
        notifications = current_user.notifications
                                    .includes(:actor, :notifiable)
                                    .recent
                                    .limit(50)

        render json: notifications.map { |n| serialize_notification(n) }
      end

      def mark_all_read
        current_user.notifications.unread.update_all(read: true)
        render json: { message: 'All marked as read' }
      end

      private

      def serialize_notification(n)
        {
          id: n.id,
          action: n.action,
          read: n.read,
          created_at: n.created_at,
          actor: {
            id: n.actor.id,
            username: n.actor.username
          },
          post_id: post_id_for(n)
        }
      end

      def post_id_for(n)
        case n.notifiable_type
        when 'Like' then n.notifiable&.post_id
        when 'Comment' then n.notifiable&.post_id
        else nil
        end
      end
    end
  end
end

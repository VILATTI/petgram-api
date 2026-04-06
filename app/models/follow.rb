class Follow < ApplicationRecord
  belongs_to :follower, class_name: 'User'
  belongs_to :followed, class_name: 'User'

  validates :follower_id, uniqueness: { scope: :followed_id }
  validate :cannot_follow_yourself

  after_create :create_notification
  after_destroy :remove_notification

  private

  def create_notification
    Notification.create!(
      user: followed,
      actor: follower,
      notifiable: self,
      action: 'followed',
      read: false
    )
  end

  def remove_notification
    Notification.find_by(notifiable: self)&.destroy
  end

  def cannot_follow_yourself
    errors.add(:follower, "can't follow yourself") if follower_id == followed_id
  end
end

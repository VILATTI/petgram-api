class Like < ApplicationRecord
  belongs_to :user
  belongs_to :post

  validates :user_id, uniqueness: { scope: :post_id }

  after_create :create_notification
  after_destroy :remove_notification

  private

  def create_notification
    return if user == post.user # не сповіщати себе

    Notification.create!(
      user: post.user,
      actor: user,
      notifiable: self,
      action: 'liked',
      read: false
    )
  end

  def remove_notification
    Notification.find_by(notifiable: self)&.destroy
  end
end

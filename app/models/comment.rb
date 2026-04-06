class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :post

  validates :body, presence: true

  after_create :create_notification

  private

  def create_notification
    return if user == post.user # не сповіщати себе

    Notification.create!(
      user: post.user,
      actor: user,
      notifiable: self,
      action: 'commented',
      read: false
    )
  end
end

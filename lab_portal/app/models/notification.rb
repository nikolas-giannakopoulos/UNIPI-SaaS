class Notification < ApplicationRecord
  belongs_to :user
  belongs_to :notifiable, polymorphic: true

  enum :notification_type, {
    friend_request: 0,
    friend_accepted: 1,
    new_message: 2,
    post_mention: 3
  }

  scope :unread, -> { where(read_at: nil) }
  scope :recent, -> { order(created_at: :desc) }

  # Broadcast notification after create
  after_create_commit :broadcast_notification

  def read?
    read_at.present?
  end

  def mark_as_read!
    update(read_at: Time.current) unless read?
  end

  private

  def broadcast_notification
    broadcast_prepend_to(
      "notifications_#{user_id}",
      target: "notifications",
      partial: "notifications/notification",
      locals: { notification: self }
    )

    # Update notification count
    broadcast_replace_to(
      "notifications_#{user_id}",
      target: "notification_count",
      html: user.notifications.unread.count
    )
  end
end

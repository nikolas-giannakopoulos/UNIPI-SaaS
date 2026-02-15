class Notification < ApplicationRecord
  belongs_to :user
  belongs_to :notifiable, polymorphic: true # Mporei na dixnei se post/message/friendship req

  enum :notification_type, {
    friend_request: 0,
    friend_accepted: 1,
    new_message: 2,
    post_mention: 3
  }

  scope :unread, -> { where(read_at: nil) } # Ean den exoun diavastei
  scope :recent, -> { order(created_at: :desc) } # Prosfates se descending

  # Otan ftiaxtei ena notification, kaloume to broadcast_notification
  after_create_commit :broadcast_notification

  def read?
    read_at.present?
  end

  def unread?
    read_at.nil?
  end

  def mark_as_read!
    update(read_at: Time.current) unless read?
  end

  private

  def broadcast_notification
    broadcast_prepend_to( # Stelnei to notification sto user
      "notifications_#{user_id}",
      target: "notifications",
      partial: "notifications/notification",
      locals: { notification: self }
    )

    unread_count = user.notifications.unread.count
    broadcast_replace_to( # Update to notification counter
      "notifications_#{user_id}",
      target: "notification_count",
      html: "<span class=\"notification-badge\" id=\"notification_count\">#{unread_count}</span>"
    )
  end
end

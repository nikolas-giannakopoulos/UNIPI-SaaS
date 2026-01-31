class Message < ApplicationRecord
  belongs_to :conversation
  belongs_to :user

  validates :content, presence: true

  # Otan ftiaxtei ena message, kaloume to broadcast_message
  after_create_commit :broadcast_message

  private

  # Prosthetei to message sto conversation list xwris refresh
  def broadcast_message
    broadcast_append_to(
      "conversation_#{conversation_id}",
      target: "conversation_#{conversation_id}_messages",
      partial: "messages/message",
      locals: { message: self, user_id: nil }
    )

    notify_participants
  end

  # Kanei notify tous participants ektos autou pou to esteile
  def notify_participants
    conversation.users.where.not(id: user_id).each do |participant|
      Notification.create(
        user: participant,
        notifiable: self,
        notification_type: :new_message,
        message: "#{user.name} sent you a message"
      )
    end
  end
end

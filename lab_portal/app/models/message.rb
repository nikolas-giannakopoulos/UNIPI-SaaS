class Message < ApplicationRecord
  belongs_to :conversation
  belongs_to :user

  validates :content, presence: true

  # Broadcast μήνυμα μετά τη δημιουργία
  # ΣΗΜΕΙΩΣΗ: Το broadcast έχει απενεργοποιηθεί γιατί προκαλεί πρόβλημα
  # με το current_user context στο Action Cable
  after_create_commit :broadcast_message

  private

  def broadcast_message
    broadcast_append_to(
      "conversation_#{conversation_id}",
      target: "conversation_#{conversation_id}_messages",
      partial: "messages/message",
      locals: { message: self, user_id: nil }
    )

    # Notify conversation participants
    notify_participants
  end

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

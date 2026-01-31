class Conversation < ApplicationRecord
  has_many :conversation_participants, dependent: :destroy
  has_many :users, through: :conversation_participants
  has_many :messages, dependent: :destroy

  validates :name, presence: true, if: :is_group?

  # Ean den yparxei hdh to conversation, to kanei create
  def self.between(user1, user2)
    conversation = joins(:conversation_participants)
                    .where(is_group: false)
                    .where(conversation_participants: { user_id: [user1.id, user2.id] })
                    .group('conversations.id')
                    .having('COUNT(conversation_participants.id) = 2')
                    .first

    conversation || create_private_conversation(user1, user2)
  end

  # Ksekina ena private conversation
  def self.create_private_conversation(user1, user2)
    conversation = create(is_group: false)
    conversation.users << [user1, user2]
    conversation
  end

  # Epistrefei to teleutaio minima tis synomilias
  def last_message
    messages.order(created_at: :desc).first
  end

  # Epistrefei ton allon user (sinomiliti)
  def other_user(current_user)
    return nil if is_group?
    users.where.not(id: current_user.id).first
  end
end

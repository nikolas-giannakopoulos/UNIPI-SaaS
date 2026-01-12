class User < ApplicationRecord
  # Devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :trackable, :omniauthable, omniauth_providers: [:google_oauth2]

  # Associations
  has_many :posts, dependent: :destroy
  has_many :sent_friendships, class_name: "Friendship", foreign_key: "initiator_id", dependent: :destroy
  has_many :received_friendships, class_name: "Friendship", foreign_key: "receiver_id", dependent: :destroy
  has_many :conversation_participants, dependent: :destroy
  has_many :conversations, through: :conversation_participants
  has_many :messages, dependent: :destroy
  has_many :notifications, dependent: :destroy

  # Validations
  validates :name, presence: true, if: :name_required?

  # Methods
  def friends
    friends_i_initiated = User.joins(:received_friendships)
                              .where(friendships: { initiator_id: id, status: :accepted })
    friends_who_initiated = User.joins(:sent_friendships)
                                .where(friendships: { receiver_id: id, status: :accepted })
    
    User.where(id: friends_i_initiated.pluck(:id) + friends_who_initiated.pluck(:id)).distinct
  end

  def friendship_with(other_user)
    Friendship.where(
      "(initiator_id = ? AND receiver_id = ?) OR (initiator_id = ? AND receiver_id = ?)",
      id, other_user.id, other_user.id, id
    ).first
  end

  def friends_with?(other_user)
    friendship = friendship_with(other_user)
    friendship&.accepted?
  end

  def last_unread_conversation_id
    # Get the most recent message received by this user (not sent by them)
    last_received_message = Message.joins(:conversation)
                                   .joins("INNER JOIN conversation_participants ON conversation_participants.conversation_id = conversations.id")
                                   .where("conversation_participants.user_id = ?", id)
                                   .where.not("messages.user_id = ?", id)
                                   .order("messages.created_at DESC")
                                   .first
    
    last_received_message&.conversation_id
  end

  def self.from_omniauth(auth)
    where(provider: auth.provider, uid: auth.uid).first_or_create do |user|
      user.email = auth.info.email
      user.password = Devise.friendly_token[0, 20]
      user.name = auth.info.name
      user.avatar_url = auth.info.image
    end
  end

  private

  def name_required?
    provider.blank?
  end
end

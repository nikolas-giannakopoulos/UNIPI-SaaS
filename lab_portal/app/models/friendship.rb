class Friendship < ApplicationRecord
  belongs_to :initiator, class_name: "User"
  belongs_to :receiver, class_name: "User"

  enum :status, { pending: 0, accepted: 1, rejected: 2 }

  # Uniqueness gia na min exoume dipla friend requests
  validates :initiator_id, uniqueness: { scope: :receiver_id, message: "Friendship already exists" }
  validate :cannot_friend_yourself

  scope :pending_requests, -> { where(status: :pending) }
  scope :accepted_friendships, -> { where(status: :accepted) }

  # Notification meta to request
  after_create :notify_receiver
  after_update :notify_acceptance, if: :saved_change_to_status?

  private

  def cannot_friend_yourself
    errors.add(:receiver_id, "cannot be the same as initiator") if initiator_id == receiver_id
  end

  # Notification ston paralipti
  def notify_receiver
    Notification.create(
      user: receiver,
      notifiable: self,
      notification_type: :friend_request,
      message: "#{initiator.name} sent you a friend request"
    )
  end

  # Notification ston apostolea meta tin apodoxi
  def notify_acceptance
    if accepted?
      Notification.create(
        user: initiator,
        notifiable: self,
        notification_type: :friend_accepted,
        message: "#{receiver.name} accepted your friend request"
      )
    end
  end
end

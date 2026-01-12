# Service για τη διαχείριση friendships
# Centralized λογική για friend requests
class FriendshipManagerService
  def initialize(current_user)
    @current_user = current_user
  end

  # Αποστολή friend request
  def send_request(receiver_id)
    receiver = User.find(receiver_id)
    
    # Έλεγχος αν υπάρχει ήδη friendship
    existing = @current_user.friendship_with(receiver)
    return { success: false, error: "Friendship already exists" } if existing

    # Δημιουργία νέου request
    friendship = Friendship.create(
      initiator: @current_user,
      receiver: receiver,
      status: :pending
    )

    if friendship.persisted?
      { success: true, friendship: friendship }
    else
      { success: false, errors: friendship.errors.full_messages }
    end
  end

  # Αποδοχή friend request
  def accept_request(friendship_id)
    friendship = Friendship.find(friendship_id)
    
    # Έλεγχος αν ο current user είναι ο receiver
    unless friendship.receiver == @current_user
      return { success: false, error: "Unauthorized" }
    end

    if friendship.update(status: :accepted)
      { success: true, friendship: friendship }
    else
      { success: false, errors: friendship.errors.full_messages }
    end
  end

  # Απόρριψη friend request
  def reject_request(friendship_id)
    friendship = Friendship.find(friendship_id)
    
    unless friendship.receiver == @current_user
      return { success: false, error: "Unauthorized" }
    end

    if friendship.update(status: :rejected)
      { success: true, friendship: friendship }
    else
      { success: false, errors: friendship.errors.full_messages }
    end
  end

  # Διαγραφή friendship
  def remove_friendship(friendship_id)
    friendship = Friendship.find(friendship_id)
    
    # Έλεγχος αν ο current user συμμετέχει στη friendship
    unless [friendship.initiator_id, friendship.receiver_id].include?(@current_user.id)
      return { success: false, error: "Unauthorized" }
    end

    if friendship.destroy
      { success: true }
    else
      { success: false, error: "Failed to remove friendship" }
    end
  end

  # Λίστα με pending requests που έχει λάβει ο user
  def pending_received_requests
    Friendship.where(receiver: @current_user, status: :pending)
  end

  # Λίστα με pending requests που έχει στείλει ο user  
  def pending_sent_requests
    Friendship.where(initiator: @current_user, status: :pending)
  end
end

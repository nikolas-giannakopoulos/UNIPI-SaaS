# Service για τη δημιουργία conversations
# Χειρίζεται τη λογική για 1-to-1 και group conversations
class ConversationCreatorService
  def initialize(current_user, user_ids, conversation_name = nil)
    @current_user = current_user
    @user_ids = Array(user_ids).map(&:to_i)
    @conversation_name = conversation_name
  end

  def call
    # Αν είναι μόνο 1 χρήστης, φτιάξε 1-to-1 conversation
    if @user_ids.size == 1
      find_or_create_private_conversation
    else
      # Αν είναι 2+ χρήστες, φτιάξε group conversation
      create_group_conversation
    end
  end

  private

  def find_or_create_private_conversation
    other_user_id = @user_ids.first
    
    # Ψάχνει αν υπάρχει ήδη conversation μεταξύ των 2 χρηστών
    existing_conversation = Conversation
      .joins(:conversation_participants)
      .where(is_group: false)
      .where(conversation_participants: { user_id: [@current_user.id, other_user_id] })
      .group('conversations.id')
      .having('COUNT(conversation_participants.id) = 2')
      .first

    return existing_conversation if existing_conversation

    # Δημιουργεί νέο αν δεν υπάρχει
    conversation = Conversation.create!(is_group: false)
    conversation.users << @current_user
    conversation.users << User.find(other_user_id)
    conversation
  end

  def create_group_conversation
    # Δημιουργεί group conversation
    name = @conversation_name.presence || generate_group_name
    conversation = Conversation.create!(is_group: true, name: name)
    
    # Προσθέτε όλους τους χρήστες
    conversation.users << @current_user
    User.where(id: @user_ids).each do |user|
      conversation.users << user unless conversation.users.include?(user)
    end
    
    conversation
  end

  def generate_group_name
    # Auto-generate group name από τα ονόματα
    user_names = User.where(id: @user_ids).pluck(:name).first(3)
    "#{@current_user.name}, #{user_names.join(', ')}"
  end
end

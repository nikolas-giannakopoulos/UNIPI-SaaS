class ConversationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_conversation, only: [:show]

  def index
    @conversations = current_user.conversations.includes(:users, :messages).order('messages.created_at DESC')
  end

  def show
    @messages = @conversation.messages.includes(:user).order(created_at: :asc)
    @message = Message.new
    
    # Mark relevant notifications as read
    current_user.notifications.unread.new_message.where(
      notifiable_id: @messages.pluck(:id)
    ).update_all(read_at: Time.current)
  end

  def create
    # Χρήση του ConversationCreatorService (Service-Oriented Architecture)
    service = ConversationCreatorService.new(
      current_user,
      params[:user_ids],
      params[:name]
    )
    
    @conversation = service.call
    
    if @conversation
      redirect_to conversation_path(@conversation)
    else
      redirect_to conversations_path, alert: "Failed to create conversation"
    end
  rescue => e
    redirect_to conversations_path, alert: "Error: #{e.message}"
  end

  private

  def set_conversation
    @conversation = current_user.conversations.find(params[:id])
  end
end

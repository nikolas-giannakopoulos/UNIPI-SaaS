class ConversationsController < ApplicationController
  before_action :authenticate_user! #Prepei na einai logged in
  before_action :set_conversation, only: [:show]

  def index #Fernei ola ta convos descending
    @conversations = current_user.conversations.includes(:users, :messages).order('messages.created_at DESC')
  end

  def show #Fernei ola ta messages tou convo
    @messages = @conversation.messages.includes(:user).order(created_at: :asc)
    @message = Message.new
    
    # Ean yparxoun 'new messages' ta markarei ws read
    current_user.notifications.unread.new_message.where(
      notifiable_id: @messages.pluck(:id)
    ).update_all(read_at: Time.current)
  end

  def create
    # Use tou ConversationCreatorService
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

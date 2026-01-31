class MessagesController < ApplicationController
  before_action :authenticate_user!

  # Vriskei to conversation, ftiaxnei minima, vriskei ton paralipti user  
  def create
    @conversation = Conversation.find(params[:conversation_id])
    @message = @conversation.messages.build(message_params)
    @message.user = current_user

    if @message.save
      respond_to do |format|
        format.turbo_stream #Turbo streams gia na to steilei apeutheias xwris refresh
        format.html { redirect_to conversation_path(@conversation), notice: "Message sent!" }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace("message_form", partial: "conversations/form", locals: { conversation: @conversation }) }
        format.html { redirect_to conversation_path(@conversation), alert: "Failed to send message" }
      end
    end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end
end

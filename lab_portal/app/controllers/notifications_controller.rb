class NotificationsController < ApplicationController
  before_action :authenticate_user!

  def index #Fernei ola ta notifications tou user
    @notifications = current_user.notifications.recent.includes(:notifiable)
  end

  def mark_as_read #Kanei ena notification san read
    @notification = current_user.notifications.find(params[:id])
    @notification.mark_as_read!
    
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to notifications_path }
    end
  end

  def mark_all_as_read #Kanei ola ta notifications san read
    current_user.notifications.unread.update_all(read_at: Time.current)
    
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to notifications_path, notice: "All notifications marked as read" }
    end
  end
end

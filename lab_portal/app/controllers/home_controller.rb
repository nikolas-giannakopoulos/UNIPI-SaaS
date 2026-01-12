class HomeController < ApplicationController
  def index
    if user_signed_in?
      @recent_posts = Post.includes(:user, :categories).recent.limit(10)
      @unread_notifications = current_user.notifications.unread.count
      @friends_count = current_user.friends.count
    end
  end
end

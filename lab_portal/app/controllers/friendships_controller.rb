class FriendshipsController < ApplicationController
  before_action :authenticate_user!

  def index
    # Χρήση του FriendshipManagerService
    @service = FriendshipManagerService.new(current_user)
    @pending_requests = @service.pending_received_requests
    @sent_requests = @service.pending_sent_requests
    @friends = current_user.friends
  end

  def create
    # Χρήση του service για αποστολή friend request
    service = FriendshipManagerService.new(current_user)
    result = service.send_request(params[:user_id])

    if result[:success]
      redirect_to user_path(params[:user_id]), notice: "Friend request sent!"
    else
      redirect_to user_path(params[:user_id]), alert: result[:error]
    end
  end

  def accept
    service = FriendshipManagerService.new(current_user)
    result = service.accept_request(params[:id])
    
    if result[:success]
      redirect_to friendships_path, notice: "Friend request accepted!"
    else
      redirect_to friendships_path, alert: result[:error]
    end
  end

  def reject
    service = FriendshipManagerService.new(current_user)
    result = service.reject_request(params[:id])
    
    if result[:success]
      redirect_to friendships_path, notice: "Friend request rejected"
    else
      redirect_to friendships_path, alert: result[:error]
    end
  end

  def update
    service = FriendshipManagerService.new(current_user)
    
    if params[:status] == 'accepted'
      result = service.accept_request(params[:id])
      redirect_to friendships_path, notice: "Friend request accepted!"
    elsif params[:status] == 'rejected'
      result = service.reject_request(params[:id])
      redirect_to friendships_path, notice: "Friend request rejected"
    else
      redirect_to friendships_path, alert: "Invalid status"
    end
  end

  def destroy
    service = FriendshipManagerService.new(current_user)
    result = service.remove_friendship(params[:id])

    if result[:success]
      redirect_to friendships_path, notice: "Friendship removed"
    else
      redirect_to friendships_path, alert: result[:error]
    end
  end
end

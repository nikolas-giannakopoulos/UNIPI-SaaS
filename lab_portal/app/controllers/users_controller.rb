class UsersController < ApplicationController
  before_action :authenticate_user!

  def index #Provoli twn userse me to given id 
    @users = User.where.not(id: current_user.id)
    
    if params[:query].present?
      @users = @users.where("name LIKE ? OR email LIKE ?", 
                            "%#{params[:query]}%", "%#{params[:query]}%")
    end

    @users = @users.page(params[:page]).per(20) if defined?(Kaminari)
  end

  def show #Provoli profile tou user
    @user = User.find(params[:id])
    @friendship = current_user.friendship_with(@user) if @user != current_user
    @posts = @user.posts.recent.limit(10)
  end
end

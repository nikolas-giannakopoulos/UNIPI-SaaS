class PostsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_post, only: [:show, :edit, :update, :destroy]
  before_action :authorize_user!, only: [:edit, :update, :destroy]

  def index #Provoli olwn twn post
    @posts = Post.includes(:user, :categories).recent

    if params[:query].present?
      @posts = @posts.search(params[:query])
    end

    if params[:category_id].present?
      @posts = @posts.by_category(params[:category_id])
    end

    @posts = @posts.page(params[:page]).per(20) if defined?(Kaminari)
    
    @categories = Category.all
  end

  def show #Provoli enos post
  end

  def new #Dimiourgia neou post
    @post = current_user.posts.build
    @categories = Category.all
  end

  def create #Dimiourgia neou post
    @post = current_user.posts.build(post_params)

    if @post.save
      redirect_to @post, notice: "Post created successfully!"
    else
      @categories = Category.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit #Edit post
    @categories = Category.all
  end

  def update #Update post
    if @post.update(post_params)
      redirect_to @post, notice: "Post updated successfully!"
    else
      @categories = Category.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy #Delete post
    @post.destroy
    redirect_to posts_path, notice: "Post deleted successfully!"
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def authorize_user!
    unless @post.user == current_user
      redirect_to posts_path, alert: "You are not authorized to perform this action."
    end
  end

  def post_params
    params.require(:post).permit(:title, :content, category_ids: [])
  end
end

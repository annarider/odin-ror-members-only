class PostsController < ApplicationController
  before_action :require_login

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(article_params)
    @post.user = @user.id

    if @post.save
      redirect_to :index
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def require_login
    if current_user.logged_in?
      render :create
    else
      redirect_to login_path
    end
  end

  def article_params
    params.require(:article).permit(:title, :body)
  end
end

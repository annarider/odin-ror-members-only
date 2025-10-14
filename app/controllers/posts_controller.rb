class PostsController < ApplicationController
  before_action :require_login

  def new
    @post = Post.new
  end

  private

  def require_login
    if current_user.logged_in?
    # allow the user to perform the action they wanted
    else
      redirect_to login_path
    end
  end
end

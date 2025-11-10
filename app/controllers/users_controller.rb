class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin, only: [:destroy]

  def index
    if current_user.admin?
      @users = User.all
    else
      flash[:alert] = "Access denied!"
      redirect_to tasks_path
    end
  end

  def destroy
    @user = User.find(params[:id])
    if @user.destroy
      flash[:notice] = "User deleted successfully."
    else
      flash[:alert] = "User could not be deleted."
    end
    redirect_to tasks_path   
  end

  private

  def authorize_admin
    unless current_user.admin?
      flash[:alert] = "Access denied! Only Admin can perform this action."
      redirect_to tasks_path
    end
  end

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end
end

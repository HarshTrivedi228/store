class AdminController < ApplicationController
  before_action :authorize_admin
  before_action :authenticate_user!
  def index
    @accounts = Account.all
    @works = Work.all
    @total_users = User.count
    @total_tasks = Task.count
    @completed_tasks = Task.where(status: "completed").count
    @pending_tasks = Task.where(status: "pending").count
  end

  private

  def authorize_admin
    unless current_account && current_account.role == "admin"
      redirect_to root_path, alert: "Access denied!"
    end
  end
end

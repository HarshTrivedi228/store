class Admin::DashboardController < ApplicationController
  before_action :authorize_admin

  def index
    @accounts = Account.all
    @works = Work.all
  end

  private

  def authorize_admin
    unless current_account && current_account.role == "admin"
      redirect_to root_path, alert: "Access denied!"
    end
  end
end

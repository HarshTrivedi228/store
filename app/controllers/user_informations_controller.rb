class UserInformationsController < ApplicationController
  before_action :authenticate_user
  before_action :authorize_admin 
  def index
#total task
@total_tasks=Task.count

#pending task
@pending_tasks=Task.where(status: 'pending').count

#completed task
@completed_tasks=Task.where(status: 'completed').status

#@Due today task
@due_today=Task.where(due_date:Date.today).count

#Total users
@total_users=User.count

  end
end

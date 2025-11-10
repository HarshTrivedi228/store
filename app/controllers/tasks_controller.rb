class TasksController < ApplicationController
  before_action :authenticate_user!

  def index
    if current_user.admin?
      @tasks = Task.all
      @total_users = User.count
      @total_tasks = Task.count
      @users = User.all 
      @completed_tasks = Task.where(status: 'completed').count
      @pending_tasks = Task.where(status: 'pending').count
      @due_today = Task.where(due_date: Date.today).count
    else
      @tasks = current_user.tasks  
    end
  end

  def show
    @task = current_user.admin? ? Task.find(params[:id]) : current_user.tasks.find(params[:id])
  end

  def new
    @task = Task.new
  end

  def create
    @task = current_user.tasks.new(task_params)
    if @task.save
      # ✅ Real-time notification for the logged-in user
      NotificationChannel.broadcast_to(
        current_user,
        message: "🎉 New Task Created: #{@task.title}"
      )

      redirect_to tasks_path, notice: "Task created successfully!"
    else
      respond_to do |format|
        format.turbo_stream
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def edit
    @task = Task.find(params[:id])
  end

  def update
    @task = Task.find(params[:id])
    if @task.update(task_params)
      NotificationChannel.broadcast_to(
        current_user,
        message: "✅ Task Updated: #{@task.title}"
      )
      redirect_to @task, notice: "Task updated successfully!"
    else
      render :edit
    end
  end

  def destroy
    @task = Task.find(params[:id])
    title = @task.title
    @task.destroy

    # ✅ Real-time delete notification
    NotificationChannel.broadcast_to(
      current_user,
      message: "🗑️ Task Deleted: #{title}"
    )

    redirect_to tasks_path, notice: "Task deleted successfully!"
  end

  private

  def authorize_admin
    unless current_user.admin?
      flash[:alert] = "Access denied! Only Admin can access this page."
      redirect_to root_path
    end
  end

  def task_params
    params.require(:task).permit(:title, :description, :due_date, :status)
  end
end

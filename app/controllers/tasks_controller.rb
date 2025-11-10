class TasksController < ApplicationController
  before_action :authenticate_user!

  # ✅ List tasks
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

  # ✅ Show single task
  def show
    @task = current_user.admin? ? Task.find(params[:id]) : current_user.tasks.find(params[:id])
  end

  # ✅ New task
  def new
    @task = Task.new
  end

  # ✅ Create task
  def create
    @task = current_user.tasks.new(task_params)

    if @task.save
      # Real-time notification
      NotificationChannel.broadcast_to(current_user, message: "Task '#{@task.title}' created successfully 🚀")

      # Flash for admin or normal user
      if current_user.admin?
        flash[:admin_alert] = "Task Created by #{current_user.email}: #{@task.attributes.slice('title','description','due_date','status')}"
      else
        flash[:notice] = "Task '#{@task.title}' created successfully"
      end

      redirect_to tasks_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  # ✅ Edit task
  def edit
    @task = Task.find(params[:id])
  end

  # ✅ Update task
  def update
    @task = Task.find(params[:id])

    if @task.update(task_params)
      # Track only relevant changes
      changes = @task.previous_changes.slice("title", "description", "due_date", "status")

      if current_user.admin? && changes.any?
        flash[:admin_alert] = "Task ##{@task.id} updated by #{current_user.email}: " +
                              changes.map { |k, v| "#{k} changed from '#{v[0]}' to '#{v[1]}'" }.join("; ")
      else
        flash[:notice] = "Task updated successfully!"
      end

      # Real-time notification
     

      redirect_to tasks_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # ✅ Delete task
  def destroy
    @task = Task.find(params[:id])
    title = @task.title
    @task.destroy

    if current_user.admin?
      flash[:admin_alert] = "Task Deleted by #{current_user.email}: '#{title}'"
    else
      flash[:notice] = "Task deleted successfully!"
    end

    redirect_to tasks_path
  end

  private

  # Strong parameters
  def task_params
    params.require(:task).permit(:title, :description, :due_date, :status)
  end
end

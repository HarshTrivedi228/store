class RegistrationsController < Devise::RegistrationsController
  before_action :load_roles, only: [:new, :create]

  def new
    @user = User.new
    super
  end

  def create
    build_resource(sign_up_params)

    if resource.save
      
      if params[:user][:role_ids].present?
        resource.roles << Role.where(id: params[:user][:role_ids])
      end

      flash[:notice] = "Signup successful!"
      sign_up(resource_name, resource)
       redirect_to tasks_path
    else
      clean_up_passwords resource
      render :new
    end
  end

  private

  def load_roles
    @roles = Role.all
  end


  def sign_up_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, role_ids: [])
  end
end

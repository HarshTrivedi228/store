class User < ApplicationRecord
  # Devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Associations
 has_many :tasks, dependent: :destroy      
  has_many :user_roles, dependent: :destroy 
  has_many :roles, through: :user_roles


  # Validations
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :password, length: { minimum: 8 }, if: -> { password.present? }

  # Role check methods
  def has_role?(role_name)
    roles.exists?(name: role_name)
  end

  def admin?
    has_role?('admin')
  end

  def user?
    has_role?('user')
  end
end


#roles is master table 
  #  roles     user_roles           
  #  id, name  id, user_id, role_id 

  #users_role
# | id | user_id   | role_id     |
# | 1  | 1 (Harsh) | 1 (Admin)   |
# | 2  | 1 (Harsh) | 2 (Manager) |

# ek user ke paas bahut saare user_roles records ho sakte hain

# User ka connection roles table se hai
# lekin seedha nahi, balki user_roles table ke through.
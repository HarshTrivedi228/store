class Task < ApplicationRecord
  belongs_to :user

  after_create_commit :broadcast_create
  after_update_commit :broadcast_update

  validates :title, format: { 
    with: /\A[a-zA-Z\s]+\z/, 
    message: "Only space and alphabets are allowed" 
  }
  validates :description, presence: true, length: { minimum: 10 }
  validate :due_date_cannot_be_in_the_past
  validates :status, inclusion: { in: %w[pending in_progress completed],
                                  message: "%{value} is not a valid status" }

  private

  def broadcast_create
    ActionCable.server.broadcast(
      "notifications_channel",
      {
        message: "New task created: #{title}",
        task_id: id,
        action: "create",
        user_name: (user&.name || "Someone")
      }
    )
  end

  def broadcast_update
    changed_fields = previous_changes.keys - ["updated_at"]
    return if changed_fields.empty?

    
   ActionCable.server.broadcast(
  "notifications_channel",
  { message: "Task updated by #{user&.name}" }
)


  end

  def due_date_cannot_be_in_the_past
    if due_date.present? && due_date < Date.today
      errors.add(:due_date, "can't be in the past")
    end
  end
end

class NotificationChannel < ApplicationCable::Channel
  def subscribed
    stream_for current_user
    Rails.logger.info " Subscribed for user ##{current_user.id}"
  end
end

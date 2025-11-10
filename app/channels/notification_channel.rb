class NotificationChannel < ApplicationCable::Channel
  def subscribed
    # "notification_#{current_user.id}" naam se unique stream
    stream_from "notification_#{current_user.id}"
  end
end

import consumer from "channels/consumer"

consumer.subscriptions.create("NotificationChannel", {
  connected() {
    console.log("Connected to NotificationChannel")
  },

  disconnected() {
    console.log("Disconnected from NotificationChannel")
  },

  received(data) {
    console.log("New notification:", data.message)

    const container = document.getElementById("notifications");
    if (!container) return;

    const notification = document.createElement("div");
    notification.classList.add("notification");
    notification.textContent = data.message;

    container.prepend(notification);

    setTimeout(() => {
      notification.style.opacity = "0";
      setTimeout(() => notification.remove(), 500);
    }, 4000);
  }
})

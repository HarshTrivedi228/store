import consumer from "channels/consumer";

consumer.subscriptions.create(
  { channel: "NotificationChannel" },
  {
    connected() {
      console.log("✅ Connected to NotificationChannel");
      alert("Connected!");
    },

    disconnected() {
      console.log("❌ Disconnected from NotificationChannel");
    },

    received(data) {
      console.log("📩 Received:", data.message);
      alert(data.message);
    },
  }
);

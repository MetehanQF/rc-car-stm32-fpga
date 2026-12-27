#pragma once
enum WStype_t { WStype_DISCONNECTED, WStype_CONNECTED, WStype_TEXT };
struct WebSocketsServer {
  struct Message { uint8_t phone; std::string text; };      // an empty text closes the connection
  std::function<void(uint8_t, WStype_t, uint8_t *, size_t)> event;
  std::deque<Message> sent;
  explicit WebSocketsServer(int) {}
  void begin() {}
  void loop() {}
  void enableHeartbeat(uint32_t, uint32_t, uint8_t) {}
  void onEvent(std::function<void(uint8_t, WStype_t, uint8_t *, size_t)> f) { event = f; }
  bool sendTXT(uint8_t phone, const char *text) { sent.push_back({phone, text}); return true; }
  void disconnect(uint8_t phone) {                          // the real one also reports it before it returns
    sent.push_back({phone, ""});
    event(phone, WStype_DISCONNECTED, nullptr, 0);
  }
};

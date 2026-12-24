#pragma once
struct WebServer {
  explicit WebServer(int) {}
  std::function<void()> page, other;
  std::string answer;
  void on(const char *, std::function<void()> f) { page = f; }
  void onNotFound(std::function<void()> f) { other = f; }
  void sendHeader(const char *name, const char *value) { answer += std::string(name) + ": " + value + "\r\n"; }
  void send(int code, const char *type, const char *body) {
    answer = "HTTP/1.1 " + std::to_string(code) + " \r\nContent-Type: " + type + "\r\nContent-Length: " +
             std::to_string(strlen(body)) + "\r\nConnection: close\r\n" + answer + "\r\n" + body;
  }
  void send_P(int code, const char *type, const char *body) { send(code, type, body); }
  void begin() {}
  void handleClient() {}
};

#pragma once
enum { WIFI_AP };
struct FakeWiFi {
  void mode(int) {}
  void softAPConfig(IPAddress, IPAddress, IPAddress) {}
  bool softAP(const char *, const char *, int = 1) { return true; }
  void setSleep(bool) {}
};
static FakeWiFi WiFi;

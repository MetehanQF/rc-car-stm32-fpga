#pragma once
#define ESP_OK 0
#define WIFI_IF_AP 1
#define WIFI_IF_STA 0
typedef int portMUX_TYPE;
#define portMUX_INITIALIZER_UNLOCKED 0
inline void portENTER_CRITICAL(portMUX_TYPE *) {}
inline void portEXIT_CRITICAL(portMUX_TYPE *) {}
struct esp_now_peer_info_t { uint8_t peer_addr[6], lmk[16], channel; int ifidx; bool encrypt; };
struct esp_now_recv_info_t { const uint8_t *src_addr; };
typedef void (*esp_now_recv_cb_t)(const esp_now_recv_info_t *, const uint8_t *, int);
struct FakeRadio { bool on = false; esp_now_peer_info_t peer{}; esp_now_recv_cb_t heard = nullptr; std::deque<std::string> sent; };
inline FakeRadio radio;
inline int esp_now_init() { radio.on = true; return ESP_OK; }
inline int esp_now_set_pmk(const uint8_t *) { return ESP_OK; }
inline int esp_now_add_peer(const esp_now_peer_info_t *p) { radio.peer = *p; return ESP_OK; }
inline int esp_now_register_recv_cb(esp_now_recv_cb_t f) { radio.heard = f; return ESP_OK; }
inline int esp_now_send(const uint8_t *, const uint8_t *data, size_t n) { radio.sent.emplace_back((const char *)data, n); return ESP_OK; }

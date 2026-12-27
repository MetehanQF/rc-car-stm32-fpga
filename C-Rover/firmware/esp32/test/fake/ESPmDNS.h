#pragma once
struct FakeMdns { bool begin(const char *) { return true; } };
static FakeMdns MDNS;

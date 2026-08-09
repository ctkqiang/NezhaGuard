#ifndef NEZHAGUARD_TUI_APP_H
#define NEZHAGUARD_TUI_APP_H

#include <atomic>
#include <chrono>
#include <cstdint>
#include <mutex>
#include <string>
#include <vector>

namespace Nezha::Tui {

struct TuiAlert {
    std::string time;
    std::string type;
    std::string ip;
    int count = 1;
    double score = 0.0;
    int severity = 0; // 0=info 1=warn 2=error 3=critical
};

struct TuiHoneyHit {
    std::string time;
    std::string src_ip;
    uint16_t dport = 0;
    std::string service;
};

struct TuiStats {
    uint64_t total_packets = 0;
    uint64_t total_bytes = 0;
    uint64_t tcp_pkts = 0;
    uint64_t udp_pkts = 0;
    uint64_t icmp_pkts = 0;
    uint64_t http_pkts = 0;
    uint64_t alert_count = 0;
    uint64_t quarantined = 0;
    uint64_t tor_nodes = 0;
    uint64_t rule_count = 0;
    uint64_t arena_kb = 0;
    double mbps = 0.0;
    double pps = 0.0;
};

class TuiApp {
public:
    TuiApp();
    ~TuiApp();

    TuiApp(const TuiApp &) = delete;
    TuiApp &operator=(const TuiApp &) = delete;

    void set_system_info(std::string os, long ncpu, std::string hostname, int pid,
                         std::string net_iface, int honeypot_ports);

    void push_alert(const TuiAlert &a);
    void push_honeypot(const TuiHoneyHit &h);
    void update_stats(const TuiStats &s);
    void set_status(const std::string &msg);

    void run();
    void stop();

private:
    void init_colors();
    void render();
    void render_header();
    void render_stats();
    void render_alerts();
    void render_honeypot();
    void render_footer();
    void handle_input(int ch);

    std::atomic<bool> running_{false};
    bool need_redraw_ = true;

    std::string os_, hostname_, net_iface_;
    long ncpu_ = 0;
    int pid_ = 0;
    int honeypot_ports_ = 0;

    mutable std::mutex stats_mtx_;
    TuiStats stats_;
    std::string status_msg_;

    mutable std::mutex alert_mtx_;
    static constexpr size_t kMaxAlerts = 200;
    std::vector<TuiAlert> alerts_;

    mutable std::mutex honey_mtx_;
    static constexpr size_t kMaxHoney = 100;
    std::vector<TuiHoneyHit> honeypot_hits_;
};

} // namespace Nezha::Tui

#endif // NEZHAGUARD_TUI_APP_H
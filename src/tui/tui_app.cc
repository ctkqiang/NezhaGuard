//
// Created by 钟智强 on 2026/8/9.
//

#include "tui_app.h"

#include <algorithm>
#include <cstring>
#include <format>
#include <ncurses.h>
#include <unistd.h>

namespace Nezha::Tui {

namespace {
    constexpr int kRefreshMs = 100;

    void box_title(WINDOW *w, const char *title) {
        box(w, 0, 0);
        mvwprintw(w, 0, 2, " %s ", title);
    }
}

TuiApp::TuiApp()  = default;
TuiApp::~TuiApp() = default;

void TuiApp::set_system_info(std::string os, long ncpu, std::string hostname,
                             int pid, std::string net_iface, int honeypot_ports) {
    os_              = std::move(os);
    ncpu_            = ncpu;
    hostname_        = std::move(hostname);
    pid_             = pid;
    net_iface_       = std::move(net_iface);
    honeypot_ports_  = honeypot_ports;
}

void TuiApp::push_alert(const TuiAlert &a) {
    std::lock_guard lk(alert_mtx_);
    if (alerts_.size() >= kMaxAlerts)
        alerts_.erase(alerts_.begin());
    alerts_.push_back(a);
}

void TuiApp::push_honeypot(const TuiHoneyHit &h) {
    std::lock_guard lk(honey_mtx_);
    if (honeypot_hits_.size() >= kMaxHoney)
        honeypot_hits_.erase(honeypot_hits_.begin());
    honeypot_hits_.push_back(h);
}

void TuiApp::update_stats(const TuiStats &s) {
    std::lock_guard lk(stats_mtx_);
    stats_ = s;
}

void TuiApp::set_status(const std::string &msg) {
    std::lock_guard lk(stats_mtx_);
    status_msg_ = msg;
}

void TuiApp::stop() { running_ = false; }

void TuiApp::init_colors() {
    start_color();
    use_default_colors();
    // color pair definitions
    init_pair(1, COLOR_CYAN,    -1); // header
    init_pair(2, COLOR_GREEN,   -1); // ok/active
    init_pair(3, COLOR_YELLOW,  -1); // warn
    init_pair(4, COLOR_RED,     -1); // error
    init_pair(5, COLOR_MAGENTA, -1); // critical
    init_pair(6, COLOR_WHITE,   -1); // default text
    init_pair(7, COLOR_BLACK,   COLOR_CYAN); // footer bar
}

void TuiApp::run() {
    initscr();
    cbreak();
    noecho();
    curs_set(0);
    keypad(stdscr, TRUE);
    timeout(kRefreshMs);
    init_colors();

    running_ = true;

    while (running_) {
        int ch = getch();
        if (ch != ERR)
            handle_input(ch);

        render();
    }

    endwin();
}

void TuiApp::handle_input(int ch) {
    switch (ch) {
        case 'q':
        case 'Q':
            running_ = false;
            break;
        case 'r':
        case 'R':
            need_redraw_ = true;
            break;
        case 'c':
        case 'C': {
            std::lock_guard lk(alert_mtx_);
            alerts_.clear();
            need_redraw_ = true;
            break;
        }
        case KEY_RESIZE:
            need_redraw_ = true;
            break;
    }
}

void TuiApp::render() {
    if (!need_redraw_) return;
    need_redraw_ = false;

    int h, w;
    getmaxyx(stdscr, h, w);
    if (h < 20 || w < 60) {
        erase();
        mvprintw(0, 0, "Terminal too small (%dx%d — need ≥60x20)", w, h);
        refresh();
        return;
    }

    erase();

    int header_h = 2;
    int stats_h  = 3;
    int footer_h = 1;
    int honeypot_h = 6;
    int alert_h = h - header_h - stats_h - footer_h - honeypot_h;
    if (alert_h < 3) { alert_h = 3; honeypot_h = h - header_h - stats_h - footer_h - alert_h; }
    if (honeypot_h < 3) honeypot_h = 3;

    int y = 0;

    WINDOW *header = newwin(header_h, w, y, 0);
    wattron(header, COLOR_PAIR(1) | A_BOLD);
    box_title(header, nullptr);
    mvwprintw(header, 0, 2, " NezhaGuard TUI %s ", "v0.0.1");
    wattroff(header, COLOR_PAIR(1) | A_BOLD);
    mvwprintw(header, 0, w - 45, "Host: %s  CPU: %ld cores  PID: %d",
              hostname_.c_str(), ncpu_, pid_);
    wnoutrefresh(header);
    y += header_h;

    WINDOW *stats = newwin(stats_h, w, y, 0);
    box_title(stats, "STATS");
    {
        std::lock_guard lk(stats_mtx_);
        mvwprintw(stats, 1, 3, "Packets: %llu  Flow: %.1fMB  Rate: %.0fpps / %.2fMbps",
                  static_cast<unsigned long long>(stats_.total_packets),
                  stats_.total_bytes / 1'000'000.0, stats_.pps, stats_.mbps);
        mvwprintw(stats, 1, w - 55, "TCP:%llu UDP:%llu ICMP:%llu HTTP:%llu",
                  static_cast<unsigned long long>(stats_.tcp_pkts),
                  static_cast<unsigned long long>(stats_.udp_pkts),
                  static_cast<unsigned long long>(stats_.icmp_pkts),
                  static_cast<unsigned long long>(stats_.http_pkts));
        mvwprintw(stats, 2, 3, "Alerts:%llu  Quarantined:%llu  Tor:%llu  Rules:%llu  Iface:%s",
                  static_cast<unsigned long long>(stats_.alert_count),
                  static_cast<unsigned long long>(stats_.quarantined),
                  static_cast<unsigned long long>(stats_.tor_nodes),
                  static_cast<unsigned long long>(stats_.rule_count),
                  net_iface_.c_str());
        if (!status_msg_.empty())
            mvwprintw(stats, 2, w - 30 - static_cast<int>(status_msg_.size()), "  %s", status_msg_.c_str());
    }
    wnoutrefresh(stats);
    y += stats_h;

    WINDOW *alerts = newwin(alert_h, w, y, 0);
    box_title(alerts, "ALERTS");
    {
        std::lock_guard lk(alert_mtx_);
        int max_lines = alert_h - 2;
        int start = std::max(0, static_cast<int>(alerts_.size()) - max_lines);
        for (int i = start; i < static_cast<int>(alerts_.size()); ++i) {
            const auto &a = alerts_[i];
            int row = 1 + (i - start);
            if (row >= alert_h - 1) break;

            int color_pair = 6; // white
            const char *sev = "INFO";
            switch (a.severity) {
                case 3: color_pair = 5; sev = "CRIT"; break;
                case 2: color_pair = 4; sev = "ERR "; break;
                case 1: color_pair = 3; sev = "WARN"; break;
                default: sev = "INFO"; break;
            }

            wattron(alerts, COLOR_PAIR(color_pair) | A_BOLD);
            mvwprintw(alerts, row, 2, "[%s]", sev);
            wattroff(alerts, COLOR_PAIR(color_pair) | A_BOLD);

            wattron(alerts, COLOR_PAIR(6));
            mvwprintw(alerts, row, 8, "%s", a.time.c_str());
            mvwprintw(alerts, row, 18, "%-14s", a.type.c_str());
            mvwprintw(alerts, row, 33, "%-18s", a.ip.c_str());
            mvwprintw(alerts, row, 52, "x%-4d", a.count);
            mvwprintw(alerts, row, 57, "%.0f分", a.score);
            mvwprintw(alerts, row, 64, "%s", a.severity >= 2 ? "⚠ HIGH" : a.severity >= 1 ? "• MED" : "· LOW");
            wattroff(alerts, COLOR_PAIR(6));
        }
        if (alerts_.empty()) {
            wattron(alerts, COLOR_PAIR(6));
            mvwprintw(alerts, 1, 3, "(暂无告警 — 等待数据…)");
            wattroff(alerts, COLOR_PAIR(6));
        }
    }
    wnoutrefresh(alerts);
    y += alert_h;

    WINDOW *honey = newwin(honeypot_h, w, y, 0);
    box_title(honey, "HONEYPOT");
    {
        std::lock_guard lk(honey_mtx_);
        int max_lines = honeypot_h - 2;
        int start = std::max(0, static_cast<int>(honeypot_hits_.size()) - max_lines);
        for (int i = start; i < static_cast<int>(honeypot_hits_.size()); ++i) {
            const auto &h = honeypot_hits_[i];
            int row = 1 + (i - start);
            if (row >= honeypot_h - 1) break;

            wattron(honey, COLOR_PAIR(2));
            mvwprintw(honey, row, 2, "%s", h.time.c_str());
            wattroff(honey, COLOR_PAIR(2));

            wattron(honey, COLOR_PAIR(6));
            mvwprintw(honey, row, 20, "%-18s", h.src_ip.c_str());
            wattroff(honey, COLOR_PAIR(6));

            wattron(honey, COLOR_PAIR(3) | A_BOLD);
            mvwprintw(honey, row, 40, "→ :%d", h.dport);
            wattroff(honey, COLOR_PAIR(3) | A_BOLD);

            wattron(honey, COLOR_PAIR(6));
            mvwprintw(honey, row, 52, "(%s)", h.service.c_str());
            wattroff(honey, COLOR_PAIR(6));
        }
        if (honeypot_hits_.empty()) {
            wattron(honey, COLOR_PAIR(6));
            mvwprintw(honey, 1, 3, "(暂无蜜罐连接 — 等待数据…)");
            wattroff(honey, COLOR_PAIR(6));
        }
    }
    wnoutrefresh(honey);
    y += honeypot_h;

    WINDOW *footer = newwin(footer_h, w, y, 0);
    wbkgd(footer, COLOR_PAIR(7));
    wattron(footer, COLOR_PAIR(7));
    mvwprintw(footer, 0, 2, " [Q] 退出  [R] 刷新  [C] 清除告警 ");
    mvwprintw(footer, 0, w - 28, " 哪吒网络安全 SIEM | %s ", os_.c_str());
    wattroff(footer, COLOR_PAIR(7));
    wnoutrefresh(footer);

    doupdate();

    // cleanup windows
    delwin(header);
    delwin(stats);
    delwin(alerts);
    delwin(honey);
    delwin(footer);
}

} // namespace Nezha::Tui
#pragma once

// Qt 核心头文件必须在信号槽定义之前
#include <QObject>
#include <QVariantList>
#include <QVariantMap>
#include <QString>
#include <QTimer>
#include <QThread>
#include <QMutex>
#include <atomic>

// ── 核心头文件 (Qt 的 #define emit 与 alert.h 冲突, 需先 undef) ──────────────
#ifdef emit
#  define NEZHA_EMIT_WAS_DEFINED
#  undef emit
#endif

#include "core/alert.h"
#include "core/detector.h"
#include "core/honeypot.h"
#include "core/event.h"
#include "core/arena.h"
#include "core/sbom_scanner.h"
#include "core/shellcode_detector.h"
#include "core/webshell_scanner.h"
#include "core/tor_checker.h"
#include "core/ipcn.h"
#include "service/notifier.h"
#include "utilities/logger.h"

#ifdef NEZHA_EMIT_WAS_DEFINED
#  define emit
#  undef NEZHA_EMIT_WAS_DEFINED
#endif

namespace Nezha::Android {

// 从父命名空间导入核心类型
using Core::AlertManager;
using Core::HoneypotListener;
using Core::TorChecker;
using Core::Arena;
using Core::SbomScanner;
using Core::WebshellScanner;
using Core::ShellcodeDetector;
using Service::Notifier;

class AndroidBridge : public QObject {
    Q_OBJECT

    Q_PROPERTY(int totalLogs READ totalLogs NOTIFY statsChanged)
    Q_PROPERTY(int totalAlerts READ totalAlerts NOTIFY statsChanged)
    Q_PROPERTY(int totalThreats READ totalThreats NOTIFY statsChanged)
    Q_PROPERTY(int runningServices READ runningServices NOTIFY statsChanged)
    Q_PROPERTY(int torBlocked READ torBlocked NOTIFY statsChanged)
    Q_PROPERTY(int engineCount READ engineCount NOTIFY statsChanged)
    Q_PROPERTY(QString deviceName READ deviceName CONSTANT)
    Q_PROPERTY(QString appVersion READ appVersion CONSTANT)
    Q_PROPERTY(QString deviceIp READ deviceIp NOTIFY statsChanged)
    Q_PROPERTY(bool isScanning READ isScanning NOTIFY scanningChanged)

    Q_PROPERTY(QVariantList logEntries READ logEntries NOTIFY logEntriesChanged)
    Q_PROPERTY(QVariantList alertEntries READ alertEntries NOTIFY alertEntriesChanged)
    Q_PROPERTY(QVariantList honeypotEntries READ honeypotEntries NOTIFY honeypotEntriesChanged)
    Q_PROPERTY(QVariantList networkStats READ networkStats NOTIFY networkStatsChanged)

public:
    explicit AndroidBridge(QObject* parent = nullptr);
    ~AndroidBridge() override;

    int totalLogs() const { return total_logs_.load(); }
    int totalAlerts() const { return total_alerts_.load(); }
    int totalThreats() const { return total_threats_.load(); }
    int runningServices() const { return running_services_.load(); }
    int torBlocked() const { return tor_blocked_.load(); }
    int engineCount() const { return 6; }
    QString deviceName() const { return device_name_; }
    QString appVersion() const { return QStringLiteral("v0.0.1"); }
    QString deviceIp() const { return device_ip_; }
    bool isScanning() const { return is_scanning_.load(); }

    QVariantList logEntries() const;
    QVariantList alertEntries() const;
    QVariantList honeypotEntries() const;
    QVariantList networkStats() const;

public slots:
    void startMonitoring();
    void stopMonitoring();
    void restartMonitoring();
    void runSbomScan(const QString& path);
    void runWebshellScan(const QString& path);
    void runShellcodeScan(const QString& path);
    void runFullScan(const QString& path);
    void runTool(const QString& toolName, const QString& args = {});
    void setSetting(const QString& key, const QString& value);
    QString getSetting(const QString& key, const QString& defaultValue = {}) const;
    void refreshNetworkInfo();

signals:
    void statsChanged();
    void scanningChanged();
    void logEntriesChanged();
    void alertEntriesChanged();
    void honeypotEntriesChanged();
    void networkStatsChanged();
    void scanComplete(int sbom, int webshell, int shellcode, int total);
    void newAlert(const QString& severity, const QString& message, const QString& source);
    void toastMessage(const QString& message);

private:
    void initModels();
    void updateDeviceInfo();

    // ── 原子计数器 ──
    std::atomic<int> total_logs_{0};
    std::atomic<int> total_alerts_{0};
    std::atomic<int> total_threats_{0};
    std::atomic<int> running_services_{0};
    std::atomic<int> tor_blocked_{0};
    std::atomic<bool> is_scanning_{false};

    QString device_name_;
    QString device_ip_;

    // ── 数据模型 ──
    QVariantList log_entries_;
    QVariantList alert_entries_;
    QVariantList honeypot_entries_;
    QVariantList network_stats_;
    mutable QMutex data_mutex_;

    // ── 核心组件 ──
    std::unique_ptr<AlertManager> alert_manager_;
    std::unique_ptr<HoneypotListener> honeypot_;
    std::unique_ptr<TorChecker> tor_checker_;
    std::unique_ptr<Notifier> notifier_;
    std::unique_ptr<Arena> arena_;

    // ── 定时器 ──
    QTimer* stats_timer_;
    QTimer* refresh_timer_;

    static constexpr int kMaxEntries = 1000;
};

} // namespace Nezha::Android

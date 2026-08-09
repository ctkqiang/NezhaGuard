#pragma once

#include <QObject>
#include <QVariantList>
#include <QVariantMap>
#include <QString>
#include <QTimer>
#include <QThread>
#include <atomic>

#include "core/alert.h"
#include "core/detector.h"
#include "core/honeypot.h"
#include "core/protocol_stats.h"
#include "core/sbom_scanner.h"
#include "core/shellcode_detector.h"
#include "core/webshell_scanner.h"
#include "core/tor_checker.h"
#include "core/ipcn.h"
#include "service/notifier.h"
#include "utilities/logger.h"

namespace Nezha::Android {

class AndroidBridge : public QObject {
    Q_OBJECT

    // ── 仪表盘属性 ──
    Q_PROPERTY(int totalLogs READ totalLogs NOTIFY statsChanged)
    Q_PROPERTY(int totalAlerts READ totalAlerts NOTIFY statsChanged)
    Q_PROPERTY(int totalThreats READ totalThreats NOTIFY statsChanged)
    Q_PROPERTY(int runningServices READ runningServices NOTIFY statsChanged)
    Q_PROPERTY(int torBlocked READ torBlocked NOTIFY statsChanged)
    Q_PROPERTY(int interceptedCount READ interceptedCount NOTIFY statsChanged)
    Q_PROPERTY(int engineCount READ engineCount NOTIFY statsChanged)
    Q_PROPERTY(int attackTypesCount READ attackTypesCount NOTIFY statsChanged)
    Q_PROPERTY(QString deviceName READ deviceName CONSTANT)
    Q_PROPERTY(QString appVersion READ appVersion CONSTANT)
    Q_PROPERTY(QString deviceIp READ deviceIp NOTIFY statsChanged)
    Q_PROPERTY(bool isScanning READ isScanning NOTIFY scanningChanged)

    // ── 日志/告警/蜜罐 模型 ──
    Q_PROPERTY(QVariantList logEntries READ logEntries NOTIFY logEntriesChanged)
    Q_PROPERTY(QVariantList alertEntries READ alertEntries NOTIFY alertEntriesChanged)
    Q_PROPERTY(QVariantList honeypotEntries READ honeypotEntries NOTIFY honeypotEntriesChanged)
    Q_PROPERTY(QVariantList networkStats READ networkStats NOTIFY networkStatsChanged)
    Q_PROPERTY(QVariantList toolResults READ toolResults NOTIFY toolResultsChanged)

public:
    explicit AndroidBridge(QObject* parent = nullptr);
    ~AndroidBridge() override;

    int totalLogs() const { return total_logs_.load(); }
    int totalAlerts() const { return total_alerts_.load(); }
    int totalThreats() const { return total_threats_.load(); }
    int runningServices() const { return running_services_.load(); }
    int torBlocked() const { return tor_blocked_.load(); }
    int interceptedCount() const { return intercepted_count_.load(); }
    int engineCount() const { return 6; }
    int attackTypesCount() const { return 13; }
    QString deviceName() const { return device_name_; }
    QString appVersion() const { return QStringLiteral("v0.0.1"); }
    QString deviceIp() const { return device_ip_; }
    bool isScanning() const { return is_scanning_.load(); }

    QVariantList logEntries() const;
    QVariantList alertEntries() const;
    QVariantList honeypotEntries() const;
    QVariantList networkStats() const;
    QVariantList toolResults() const;

public slots:
    // ── 引擎控制 ──
    void startMonitoring();
    void stopMonitoring();
    void restartMonitoring();

    // ── 安全扫描 ──
    void runSbomScan(const QString& path);
    void runWebshellScan(const QString& path);
    void runShellcodeScan(const QString& path);
    void runFullScan(const QString& path);

    // ── 工具操作 ──
    void runTool(const QString& toolName, const QString& args = {});
    void clearToolResults();

    // ── 设置 ──
    void setSetting(const QString& key, const QString& value);
    QString getSetting(const QString& key, const QString& defaultValue = {}) const;

    // ── 网络操作 ──
    void refreshNetworkInfo();
    void checkTorNodes();

signals:
    void statsChanged();
    void scanningChanged();
    void logEntriesChanged();
    void alertEntriesChanged();
    void honeypotEntriesChanged();
    void networkStatsChanged();
    void toolResultsChanged();

    void scanProgress(const QString& phase, int current, int total);
    void scanComplete(int sbomFindings, int webshellFindings, int shellcodeFindings, int totalFiles);
    void newAlert(const QString& severity, const QString& message, const QString& source);
    void errorOccurred(const QString& title, const QString& message);
    void toastMessage(const QString& message);

private:
    void initModels();
    void connectSignals();
    void updateDeviceInfo();
    QVariantMap makeLogEntry(const QString& timestamp, const QString& message,
                             const QString& source, const QString& level) const;
    QVariantMap makeAlertEntry(const QString& timestamp, const QString& message,
                               const QString& severity, const QString& source,
                               const QString& attackType) const;
    QVariantMap makeHoneypotEntry(const QString& timestamp, const QString& attackerIp,
                                  int port, const QString& payload,
                                  const QString& geoInfo) const;

    // ── 原子计数器 ──
    std::atomic<int> total_logs_{0};
    std::atomic<int> total_alerts_{0};
    std::atomic<int> total_threats_{0};
    std::atomic<int> running_services_{0};
    std::atomic<int> tor_blocked_{0};
    std::atomic<int> intercepted_count_{0};
    std::atomic<bool> is_scanning_{false};

    QString device_name_;
    QString device_ip_;

    // ── 数据模型 ──
    QVariantList log_entries_;
    QVariantList alert_entries_;
    QVariantList honeypot_entries_;
    QVariantList network_stats_;
    QVariantList tool_results_;
    mutable QMutex data_mutex_;

    // ── 核心组件 ──
    std::unique_ptr<AlertManager> alert_manager_;
    std::unique_ptr<Honeypot> honeypot_;
    std::unique_ptr<ProtocolStats> protocol_stats_;
    std::unique_ptr<TorChecker> tor_checker_;
    std::unique_ptr<Notifier> notifier_;

    // ── 定时器 ──
    QTimer* stats_timer_;
    QTimer* refresh_timer_;

    static constexpr int kMaxEntries = 1000;
};

} // namespace Nezha::Android

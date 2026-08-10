#include "android_bridge.h"

#include <QDateTime>
#include <QNetworkInterface>
#include <QHostInfo>
#include <QSettings>

namespace Nezha::Android {

// ── 辅助: Severity → 中文字符串 ──────────────────────────────────────────────
static QString severityLabel(Severity lv) {
    using enum Severity;
    switch (lv) {
        case Critical: return QStringLiteral("严重");
        case Error:    return QStringLiteral("错误");
        case Warn:     return QStringLiteral("警告");
        case Info:     return QStringLiteral("信息");
        case Debug:    return QStringLiteral("调试");
        case Trace:    return QStringLiteral("追踪");
        default:       return QStringLiteral("未知");
    }
}

// ── 辅助: string_view → QString ────────────────────────────────────────────
static QString svToQ(std::string_view sv) {
    return QString::fromUtf8(sv.data(), (int)sv.size());
}

AndroidBridge::AndroidBridge(QObject* parent)
    : QObject(parent)
{
    initModels();
    updateDeviceInfo();
}

AndroidBridge::~AndroidBridge() = default;

void AndroidBridge::initModels() {
    log_entries_.reserve(kMaxEntries);
    alert_entries_.reserve(kMaxEntries);
    honeypot_entries_.reserve(kMaxEntries);

    network_stats_ = {
        QVariantMap{{"protocol", "TCP"},  {"count", 0}},
        QVariantMap{{"protocol", "UDP"},  {"count", 0}},
        QVariantMap{{"protocol", "HTTP"}, {"count", 0}},
        QVariantMap{{"protocol", "其他"}, {"count", 0}},
    };

    stats_timer_ = new QTimer(this);
    stats_timer_->setInterval(2000);
    connect(stats_timer_, &QTimer::timeout, this, &AndroidBridge::statsChanged);

    refresh_timer_ = new QTimer(this);
    refresh_timer_->setInterval(3000);

    // 初始化告警管理器
    alert_manager_ = std::make_unique<AlertManager>();
    alert_manager_->set_callback([this](const Core::Alert& alert) {
        QMetaObject::invokeMethod(this, [this, alert]() {
            QMutexLocker lock(&data_mutex_);

            auto entry = QVariantMap{
                {"timestamp",  QDateTime::currentDateTime().toString("HH:mm:ss")},
                {"message",    QString::fromUtf8(alert.detail.data(), (int)alert.detail.size())},
                {"severity",   severityLabel(alert.level)},
                {"source",     svToQ(alert.src_ip)},
                {"attackType", QString::fromUtf8(Core::attack_type_cstr(alert.type))},
            };

            if (alert_entries_.size() >= kMaxEntries)
                alert_entries_.removeFirst();
            alert_entries_.append(entry);

            total_alerts_.fetch_add(1);
            if (alert.level >= Severity::Error)
                total_threats_.fetch_add(1);

            emit alertEntriesChanged();
            emit statsChanged();
            emit newAlert(severityLabel(alert.level),
                         QString::fromUtf8(alert.detail.data(), (int)alert.detail.size()),
                         svToQ(alert.src_ip));
        }, Qt::QueuedConnection);
    });

    // 日志入口
    log_entries_ = {
        QVariantMap{{"timestamp", "--:--:--"}, {"message", "哪吒网络安全 Android 版已就绪"}, {"source", "系统"}, {"level", "信息"}},
        QVariantMap{{"timestamp", "--:--:--"}, {"message", "正在初始化安全引擎…"}, {"source", "系统"}, {"level", "信息"}},
    };
    total_logs_.store(2);
    emit logEntriesChanged();
}

void AndroidBridge::updateDeviceInfo() {
    device_name_ = QHostInfo::localHostName();
    const auto interfaces = QNetworkInterface::allInterfaces();
    for (const auto& iface : interfaces) {
        if (iface.flags().testFlag(QNetworkInterface::IsUp) &&
            !iface.flags().testFlag(QNetworkInterface::IsLoopBack)) {
            for (const auto& entry : iface.addressEntries()) {
                if (entry.ip().protocol() == QAbstractSocket::IPv4Protocol) {
                    device_ip_ = entry.ip().toString();
                    return;
                }
            }
        }
    }
    device_ip_ = QStringLiteral("127.0.0.1");
}

void AndroidBridge::startMonitoring() {
    arena_ = std::make_unique<Arena>();

    // ── 蜜罐 ──
    honeypot_ = std::make_unique<HoneypotListener>();
    // 添加 9 个监听端口
    honeypot_->add_port(22,   PROTO_TCP, "SSH");
    honeypot_->add_port(23,   PROTO_TCP, "Telnet");
    honeypot_->add_port(3306, PROTO_TCP, "MySQL");
    honeypot_->add_port(6379, PROTO_TCP, "Redis");
    honeypot_->add_port(8080, PROTO_TCP, "HTTP");
    honeypot_->add_port(8443, PROTO_TCP, "HTTPS");
    honeypot_->add_port(5432, PROTO_TCP, "PostgreSQL");
    honeypot_->add_port(27017, PROTO_TCP,"MongoDB");
    honeypot_->add_port(9000, PROTO_TCP, "QuestDB");

    honeypot_->start(*arena_, [this](const Core::event& ev) {
        QMetaObject::invokeMethod(this, [this, ev]() {
            QMutexLocker lock(&data_mutex_);
            auto entry = QVariantMap{
                {"timestamp", QDateTime::currentDateTime().toString("HH:mm:ss")},
                {"attackerIp", QString::fromStdString(ev.src.to_string())},
                {"port", ev.sport},
                {"payload", QString::fromUtf8(ev.msg.data(), (int)ev.msg.size()).left(120)},
                {"service", QString::fromUtf8(Core::to_cstr(ev.source))},
            };
            if (honeypot_entries_.size() >= kMaxEntries)
                honeypot_entries_.removeFirst();
            honeypot_entries_.append(entry);
            emit honeypotEntriesChanged();
        }, Qt::QueuedConnection);
    });

    // ── Tor 检查 ──
    tor_checker_ = std::make_unique<TorChecker>();
    tor_checker_->initialize();

    running_services_.store(6);
    stats_timer_->start();

    {
        QMutexLocker lock(&data_mutex_);
        log_entries_.append(QVariantMap{
            {"timestamp", QDateTime::currentDateTime().toString("HH:mm:ss")},
            {"message", "安全监控引擎已启动 — 检测器/蜜罐/Tor/协议统计"},
            {"source", "引擎"},
            {"level", "已启动"},
        });
        total_logs_.fetch_add(1);
    }
    emit logEntriesChanged();
    emit statsChanged();
    emit toastMessage("监控引擎已启动");
}

void AndroidBridge::stopMonitoring() {
    stats_timer_->stop();
    if (honeypot_) honeypot_->stop();
    running_services_.store(0);
    emit statsChanged();
    emit toastMessage("监控引擎已停止");
}

void AndroidBridge::restartMonitoring() {
    stopMonitoring();
    startMonitoring();
}

// ── 安全扫描 ─────────────────────────────────────────────────────────────────

void AndroidBridge::runSbomScan(const QString& path) {
    is_scanning_.store(true);
    emit scanningChanged();
    QThread::create([this, path]() {
        SbomScanner scanner;
        scanner.add_target(path.toStdString());
        auto findings = scanner.scan();
        int count = static_cast<int>(findings.size());
        QMetaObject::invokeMethod(this, [this, count]() {
            is_scanning_.store(false);
            emit scanningChanged();
            emit scanComplete(count, 0, 0, 1);
            emit toastMessage(QString("SBOM 扫描完成，发现 %1 个漏洞").arg(count));
        }, Qt::QueuedConnection);
    })->start();
}

void AndroidBridge::runWebshellScan(const QString& path) {
    is_scanning_.store(true);
    emit scanningChanged();
    QThread::create([this, path]() {
        WebshellScanner scanner;
        scanner.add_target(path.toStdString(), "Android scan");
        auto results = scanner.scan_once();
        int count = static_cast<int>(results.size());
        QMetaObject::invokeMethod(this, [this, count]() {
            is_scanning_.store(false);
            emit scanningChanged();
            emit scanComplete(0, count, 0, 1);
            emit toastMessage(QString("Webshell 扫描完成，发现 %1 个可疑文件").arg(count));
        }, Qt::QueuedConnection);
    })->start();
}

void AndroidBridge::runShellcodeScan(const QString& path) {
    is_scanning_.store(true);
    emit scanningChanged();
    QThread::create([this, path]() {
        auto results = ShellcodeDetector::scan_file(path.toStdString());
        int count = static_cast<int>(results.size());
        QMetaObject::invokeMethod(this, [this, count]() {
            is_scanning_.store(false);
            emit scanningChanged();
            emit scanComplete(0, 0, count, 1);
            emit toastMessage(QString("Shellcode 扫描完成，发现 %1 个匹配模式").arg(count));
        }, Qt::QueuedConnection);
    })->start();
}

void AndroidBridge::runFullScan(const QString& path) {
    is_scanning_.store(true);
    emit scanningChanged();
    QThread::create([this, path]() {
        SbomScanner sbomScanner;
        sbomScanner.add_target(path.toStdString());
        auto sbom = sbomScanner.scan();

        WebshellScanner wsScanner;
        wsScanner.add_target(path.toStdString(), "Full scan");
        auto ws = wsScanner.scan_once();

        auto sc = ShellcodeDetector::scan_file(path.toStdString());

        int s = static_cast<int>(sbom.size());
        int w = static_cast<int>(ws.size());
        int c = static_cast<int>(sc.size());
        QMetaObject::invokeMethod(this, [this, s, w, c]() {
            is_scanning_.store(false);
            emit scanningChanged();
            emit scanComplete(s, w, c, 1);
            emit toastMessage(QString("全面扫描完成：SBOM %1 / Webshell %2 / Shellcode %3").arg(s).arg(w).arg(c));
        }, Qt::QueuedConnection);
    })->start();
}

// ── 工具 ─────────────────────────────────────────────────────────────────────

void AndroidBridge::runTool(const QString& toolName, const QString& args) {
    QMutexLocker lock(&data_mutex_);
    QVariantMap result;
    result["tool"] = toolName;
    result["time"] = QDateTime::currentDateTime().toString("HH:mm:ss");
    result["output"] = QString("工具 '%1' 已就绪 (Android 适配)").arg(toolName);
    result["success"] = true;
    Q_UNUSED(args)
}

// ── 设置 ─────────────────────────────────────────────────────────────────────

void AndroidBridge::setSetting(const QString& key, const QString& value) {
    QSettings("NezhaGuard", "NezhaGuardAndroid").setValue(key, value);
}

QString AndroidBridge::getSetting(const QString& key, const QString& defaultValue) const {
    return QSettings("NezhaGuard", "NezhaGuardAndroid").value(key, defaultValue).toString();
}

void AndroidBridge::refreshNetworkInfo() {
    emit networkStatsChanged();
}

// ── 数据访问 ─────────────────────────────────────────────────────────────────

QVariantList AndroidBridge::logEntries() const {
    QMutexLocker lock(&data_mutex_);
    return log_entries_;
}

QVariantList AndroidBridge::alertEntries() const {
    QMutexLocker lock(&data_mutex_);
    return alert_entries_;
}

QVariantList AndroidBridge::honeypotEntries() const {
    QMutexLocker lock(&data_mutex_);
    return honeypot_entries_;
}

QVariantList AndroidBridge::networkStats() const {
    QMutexLocker lock(&data_mutex_);
    return network_stats_;
}

} // namespace Nezha::Android

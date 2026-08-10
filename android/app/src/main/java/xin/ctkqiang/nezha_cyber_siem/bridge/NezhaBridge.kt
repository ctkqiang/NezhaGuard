package xin.ctkqiang.nezha_cyber_siem.bridge

import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

data class LogEntry(
    val timestamp: String,
    val message: String,
    val source: String,
    val level: String
)

data class AlertEntry(
    val timestamp: String,
    val message: String,
    val severity: String,
    val source: String,
    val attackType: String
)

data class HoneypotEntry(
    val timestamp: String,
    val attackerIp: String,
    val port: String,
    val payload: String
)

class NezhaBridge {

    companion object {
        init { System.loadLibrary("nezhaguard_jni") }
    }

    private val _totalLogs = MutableStateFlow(0)
    val totalLogs: StateFlow<Int> = _totalLogs.asStateFlow()

    private val _totalAlerts = MutableStateFlow(0)
    val totalAlerts: StateFlow<Int> = _totalAlerts.asStateFlow()

    private val _totalThreats = MutableStateFlow(0)
    val totalThreats: StateFlow<Int> = _totalThreats.asStateFlow()

    private val _torBlocked = MutableStateFlow(0)
    val torBlocked: StateFlow<Int> = _torBlocked.asStateFlow()

    private val _isRunning = MutableStateFlow(false)
    val isRunning: StateFlow<Boolean> = _isRunning.asStateFlow()

    private val _logs = MutableStateFlow<List<LogEntry>>(emptyList())
    val logs: StateFlow<List<LogEntry>> = _logs.asStateFlow()

    private val _alerts = MutableStateFlow<List<AlertEntry>>(emptyList())
    val alerts: StateFlow<List<AlertEntry>> = _alerts.asStateFlow()

    private val _honeypots = MutableStateFlow<List<HoneypotEntry>>(emptyList())
    val honeypots: StateFlow<List<HoneypotEntry>> = _honeypots.asStateFlow()

    fun init() {
        nativeInit()
        addLog("系统", "哪吒网络安全 Android 版已就绪", "信息")
        addLog("引擎", "正在初始化安全引擎…", "信息")
    }

    fun startMonitoring() {
        nativeStartMonitoring()
        _isRunning.value = true
        addLog("引擎", "安全监控引擎已启动 — 检测器/蜜罐/Tor", "已启动")
        refreshStats()
    }

    fun stopMonitoring() {
        nativeStopMonitoring()
        _isRunning.value = false
        addLog("引擎", "监控引擎已停止", "信息")
        refreshStats()
    }

    fun refreshStats() {
        _totalLogs.value = nativeGetTotalLogs()
        _totalAlerts.value = nativeGetTotalAlerts()
        _totalThreats.value = nativeGetTotalThreats()
        _torBlocked.value = nativeGetTorBlocked()
    }

    @Suppress("unused")
    fun onLog(tag: String, message: String, level: String) {
        addLog(tag, message, level)
        refreshStats()
    }

    @Suppress("unused")
    fun onAlert(severity: String, message: String, source: String) {
        val entry = AlertEntry(
            timestamp = java.text.SimpleDateFormat("HH:mm:ss", java.util.Locale.getDefault()).format(java.util.Date()),
            message = message,
            severity = severity,
            source = source,
            attackType = ""
        )
        _alerts.value = (_alerts.value + entry).takeLast(200)
        refreshStats()
    }

    @Suppress("unused")
    fun onHoneypot(ip: String, port: String, payload: String) {
        val entry = HoneypotEntry(
            timestamp = java.text.SimpleDateFormat("HH:mm:ss", java.util.Locale.getDefault()).format(java.util.Date()),
            attackerIp = ip,
            port = port,
            payload = payload.take(120)
        )
        _honeypots.value = (_honeypots.value + entry).takeLast(100)
    }

    @Suppress("unused")
    fun onStatsChanged() {
        refreshStats()
    }

    private fun addLog(source: String, message: String, level: String) {
        val entry = LogEntry(
            timestamp = java.text.SimpleDateFormat("HH:mm:ss", java.util.Locale.getDefault()).format(java.util.Date()),
            message = message,
            source = source,
            level = level
        )
        _logs.value = (_logs.value + entry).takeLast(500)
    }

    private external fun nativeInit()
    private external fun nativeStartMonitoring()
    private external fun nativeStopMonitoring()
    private external fun nativeGetTotalLogs(): Int
    private external fun nativeGetTotalAlerts(): Int
    private external fun nativeGetTotalThreats(): Int
    private external fun nativeGetTorBlocked(): Int
    private external fun nativeIsRunning(): Boolean
    private external fun nativeGetVersion(): String
}

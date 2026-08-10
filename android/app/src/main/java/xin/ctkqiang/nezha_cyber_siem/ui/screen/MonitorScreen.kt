package xin.ctkqiang.nezha_cyber_siem.ui.screen

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import xin.ctkqiang.nezha_cyber_siem.bridge.LogEntry
import xin.ctkqiang.nezha_cyber_siem.bridge.NezhaBridge
import xin.ctkqiang.nezha_cyber_siem.ui.component.SeverityBadge
import xin.ctkqiang.nezha_cyber_siem.ui.theme.*

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun MonitorScreen(bridge: NezhaBridge) {
    val logs by bridge.logs.collectAsState()
    var selectedTab by remember { mutableIntStateOf(0) }

    Column(Modifier.fillMaxSize().background(Bg)) {
        TabRow(
            selectedTabIndex = selectedTab,
            containerColor = Sheet,
            contentColor = Strawberry
        ) {
            Tab(selectedTab == 0, onClick = { selectedTab = 0 }) { Text("日志", Modifier.padding(12.dp)) }
            Tab(selectedTab == 1, onClick = { selectedTab = 1 }) { Text("告警", Modifier.padding(12.dp)) }
        }

        when (selectedTab) {
            0 -> LogList(logs.reversed().take(50))
            1 -> AlertList(bridge)
        }
    }
}

@Composable
private fun LogList(entries: List<LogEntry>) {
    LazyColumn(
        Modifier.fillMaxSize().padding(horizontal = 16.dp),
        verticalArrangement = Arrangement.spacedBy(8.dp),
        contentPadding = PaddingValues(vertical = 12.dp)
    ) {
        items(entries.size) { i ->
            val e = entries[i]
            Card(
                Modifier.fillMaxWidth(),
                shape = RoundedCornerShape(8.dp),
                colors = CardDefaults.cardColors(containerColor = Card)
            ) {
                Row(Modifier.padding(10.dp), verticalAlignment = Alignment.CenterVertically) {
                    Text(e.timestamp, color = Muted, style = MaterialTheme.typography.labelSmall, modifier = Modifier.width(52.dp))
                    Box(Modifier.size(6.dp).clip(RoundedCornerShape(3.dp)).background(
                        when(e.level) { "错误" -> Coral; "警告" -> WarnColor; "已启动" -> Mint; else -> Sky }
                    ))
                    Spacer(Modifier.width(8.dp))
                    Column(Modifier.weight(1f)) {
                        Text(e.message, color = Text, maxLines = 1, style = MaterialTheme.typography.bodyMedium)
                        Text(e.source, color = Muted, style = MaterialTheme.typography.labelSmall)
                    }
                }
            }
        }
        item { Spacer(Modifier.height(80.dp)) }
    }
}

@Composable
private fun AlertList(bridge: NezhaBridge) {
    val alerts by bridge.alerts.collectAsState()
    LazyColumn(
        Modifier.fillMaxSize().padding(horizontal = 16.dp),
        verticalArrangement = Arrangement.spacedBy(8.dp),
        contentPadding = PaddingValues(vertical = 12.dp)
    ) {
        items(alerts.reversed().take(50).size) { i ->
            val a = alerts.reversed()[i]
            Card(
                Modifier.fillMaxWidth(),
                shape = RoundedCornerShape(14.dp),
                colors = CardDefaults.cardColors(containerColor = Card)
            ) {
                Row(Modifier.padding(12.dp), verticalAlignment = Alignment.CenterVertically) {
                    Box(Modifier.width(3.dp).height(40.dp).clip(RoundedCornerShape(2.dp)).background(
                        when(a.severity) { "严重" -> CritColor; "错误" -> ErrorColor; "警告" -> WarnColor; else -> InfoColor }
                    ))
                    Spacer(Modifier.width(10.dp))
                    SeverityBadge(a.severity)
                    Spacer(Modifier.width(10.dp))
                    Column(Modifier.weight(1f)) {
                        Text(a.message, color = Text, maxLines = 1, style = MaterialTheme.typography.bodyLarge, fontWeight = FontWeight.Medium)
                        Text("来自 ${a.source}", color = Muted, style = MaterialTheme.typography.labelSmall)
                    }
                    Text(a.timestamp, color = Muted, style = MaterialTheme.typography.labelSmall)
                }
            }
        }
        item { Spacer(Modifier.height(80.dp)) }
    }
}

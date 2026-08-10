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
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import xin.ctkqiang.nezha_cyber_siem.bridge.NezhaBridge
import xin.ctkqiang.nezha_cyber_siem.ui.theme.*

@Composable
fun SettingsScreen(bridge: NezhaBridge) {
    val isRunning by bridge.isRunning.collectAsState()
    var themeMode by remember { mutableIntStateOf(0) }

    LazyColumn(
        Modifier.fillMaxSize().background(Bg).padding(horizontal = 16.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp),
        contentPadding = PaddingValues(vertical = 16.dp)
    ) {
        item {
            Text("系统设置", style = MaterialTheme.typography.headlineMedium, color = Text)
        }

        item { Text("引擎控制", style = MaterialTheme.typography.titleMedium, color = Text) }

        item {
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                Button(
                    onClick = { bridge.startMonitoring() },
                    Modifier.weight(1f).height(52.dp),
                    shape = RoundedCornerShape(14.dp),
                    colors = ButtonDefaults.buttonColors(containerColor = Matcha),
                    enabled = !isRunning
                ) { Text("启动引擎", color = Color.White, fontWeight = FontWeight.Bold) }

                Button(
                    onClick = { bridge.stopMonitoring() },
                    Modifier.weight(1f).height(52.dp),
                    shape = RoundedCornerShape(14.dp),
                    colors = ButtonDefaults.buttonColors(containerColor = Coral),
                    enabled = isRunning
                ) { Text("停止引擎", color = Color.White, fontWeight = FontWeight.Bold) }
            }
        }

        item { Text("主题偏好", style = MaterialTheme.typography.titleMedium, color = Text) }

        item {
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                listOf("深色" to 0, "浅色" to 1, "跟随系统" to 2).forEach { (label, idx) ->
                    FilterChip(
                        selected = themeMode == idx,
                        onClick = { themeMode = idx },
                        label = { Text(label) },
                        Modifier.weight(1f),
                        colors = FilterChipDefaults.filterChipColors(
                            selectedContainerColor = Strawberry.copy(alpha = 0.15f),
                            containerColor = Card
                        )
                    )
                }
            }
        }

        item { Text("通知渠道", style = MaterialTheme.typography.titleMedium, color = Text) }

        listOf("系统通知", "飞书", "钉钉", "企业微信", "Telegram", "Slack", "Discord", "邮件").forEach { name ->
            item {
                Card(
                    Modifier.fillMaxWidth(),
                    shape = RoundedCornerShape(14.dp),
                    colors = CardDefaults.cardColors(containerColor = Card)
                ) {
                    Row(Modifier.fillMaxWidth().padding(12.dp), verticalAlignment = Alignment.CenterVertically) {
                        Text(name, Modifier.weight(1f), color = Text)
                        Switch(checked = true, onCheckedChange = {})
                    }
                }
            }
        }

        item {
            Card(
                Modifier.fillMaxWidth(),
                shape = RoundedCornerShape(20.dp),
                colors = CardDefaults.cardColors(containerColor = Card)
            ) {
                Column(Modifier.fillMaxWidth().padding(20.dp), horizontalAlignment = Alignment.CenterHorizontally) {
                    Text("哪吒网络安全 SIEM", color = Strawberry, fontWeight = FontWeight.Bold)
                    Text("v0.0.1", color = Muted, style = MaterialTheme.typography.bodyMedium)
                    Text("C++26 NDK + Kotlin Compose", color = Muted, style = MaterialTheme.typography.labelSmall)
                    Text("© 2026 钟智强 · 哪吒网络安全", color = Muted, style = MaterialTheme.typography.labelSmall)
                }
            }
        }

        item { Spacer(Modifier.height(80.dp)) }
    }
}

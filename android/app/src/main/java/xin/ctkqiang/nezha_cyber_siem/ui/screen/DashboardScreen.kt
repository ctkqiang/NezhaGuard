package xin.ctkqiang.nezha_cyber_siem.ui.screen

import androidx.compose.animation.core.*
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import xin.ctkqiang.nezha_cyber_siem.bridge.NezhaBridge
import xin.ctkqiang.nezha_cyber_siem.ui.component.SeverityBadge
import xin.ctkqiang.nezha_cyber_siem.ui.component.StatCard
import xin.ctkqiang.nezha_cyber_siem.ui.theme.*

@Composable
fun DashboardScreen(bridge: NezhaBridge) {
    val logs by bridge.totalLogs.collectAsState()
    val alerts by bridge.totalAlerts.collectAsState()
    val threats by bridge.totalThreats.collectAsState()
    val isRunning by bridge.isRunning.collectAsState()
    val torBlocked by bridge.torBlocked.collectAsState()
    val recentAlerts by bridge.alerts.collectAsState()

    val scanAngle = remember { Animatable(0f) }
    LaunchedEffect(Unit) {
        scanAngle.animateTo(360f, animationSpec = infiniteRepeatable(
            animation = tween(2800, easing = LinearEasing),
            repeatMode = RepeatMode.Restart
        ))
    }

    LazyColumn(
        modifier = Modifier
            .fillMaxSize()
            .background(Bg)
            .padding(horizontal = 16.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp),
        contentPadding = PaddingValues(vertical = 16.dp)
    ) {
        item {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Box(
                    modifier = Modifier
                        .size(40.dp)
                        .clip(RoundedCornerShape(14.dp))
                        .background(Strawberry),
                    contentAlignment = Alignment.Center
                ) {
                    Text("NZ", color = Text, fontWeight = FontWeight.Bold)
                }
                Spacer(Modifier.width(12.dp))
                Column {
                    Text("哪吒网络安全", style = MaterialTheme.typography.headlineMedium, color = Text)
                    Text("v0.0.1", style = MaterialTheme.typography.labelSmall, color = Muted)
                }
                Spacer(Modifier.weight(1f))
                val pulse by rememberInfiniteTransition().animateFloat(
                    1f, 1.4f, infiniteRepeatable(tween(1200), RepeatMode.Reverse)
                )
                Box(
                    Modifier
                        .size((10 * pulse).dp)
                        .clip(CircleShape)
                        .background(Matcha)
                )
                Spacer(Modifier.width(6.dp))
                Text(
                    if (isRunning) "运行中" else "已停止",
                    style = MaterialTheme.typography.labelSmall,
                    color = if (isRunning) Matcha else Muted
                )
            }
        }

        item {
            Card(
                modifier = Modifier.fillMaxWidth().height(200.dp),
                shape = RoundedCornerShape(20.dp),
                colors = CardDefaults.cardColors(containerColor = Card)
            ) {
                Box(contentAlignment = Alignment.Center, modifier = Modifier.fillMaxSize()) {
                    Box(
                        modifier = Modifier
                            .size(140.dp)
                            .clip(CircleShape)
                            .border(1.dp, Mint.copy(alpha = 0.15f), CircleShape)
                    )
                    Box(
                        modifier = Modifier
                            .size(100.dp)
                            .clip(CircleShape)
                            .border(1.dp, Mint.copy(alpha = 0.1f), CircleShape)
                    )
                    Box(
                        modifier = Modifier
                            .size(8.dp)
                            .rotate(scanAngle.value)
                            .clip(CircleShape)
                            .background(
                                Brush.sweepGradient(
                                    0f to Mint.copy(alpha = 0.3f),
                                    0.15f to Mint.copy(alpha = 0.05f),
                                    1f to Mint.copy(alpha = 0f)
                                )
                            )
                    )
                    Box(
                        modifier = Modifier
                            .size(6.dp)
                            .clip(CircleShape)
                            .background(Strawberry)
                    )
                }
            }
        }

        item {
            Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
                Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    StatCard("日志记录", logs, Strawberry, Modifier.weight(1f))
                    StatCard("安全告警", alerts, Coral, Modifier.weight(1f))
                }
                Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    StatCard("威胁事件", threats, Peachy, Modifier.weight(1f))
                    StatCard("Tor 拦截", torBlocked, Mint, Modifier.weight(1f))
                }
            }
        }

        item {
            Text("最近安全告警", style = MaterialTheme.typography.titleMedium, color = Text)
        }

        if (recentAlerts.isEmpty()) {
            item {
                Card(
                    Modifier.fillMaxWidth().height(80.dp),
                    shape = RoundedCornerShape(14.dp),
                    colors = CardDefaults.cardColors(containerColor = Card.copy(alpha = 0.5f))
                ) {
                    Box(Modifier.fillMaxSize(), contentAlignment = Alignment.Center) {
                        Text("暂无安全告警，系统运行正常", color = Muted)
                    }
                }
            }
        }

        items(recentAlerts.takeLast(8).reversed().size) { i ->
            val a = recentAlerts.takeLast(8).reversed()[i]
            Card(
                Modifier.fillMaxWidth(),
                shape = RoundedCornerShape(14.dp),
                colors = CardDefaults.cardColors(containerColor = Card)
            ) {
                Row(
                    Modifier.padding(12.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    SeverityBadge(a.severity)
                    Spacer(Modifier.width(12.dp))
                    Column(Modifier.weight(1f)) {
                        Text(a.message, color = Text, maxLines = 1, style = MaterialTheme.typography.bodyLarge)
                        Text("来自 ${a.source}", color = Muted, style = MaterialTheme.typography.labelSmall)
                    }
                    Text(a.timestamp, color = Muted, style = MaterialTheme.typography.labelSmall)
                }
            }
        }

        item { Spacer(Modifier.height(80.dp)) }
    }
}

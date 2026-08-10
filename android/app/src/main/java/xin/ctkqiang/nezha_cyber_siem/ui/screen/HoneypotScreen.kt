package xin.ctkqiang.nezha_cyber_siem.ui.screen

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import xin.ctkqiang.nezha_cyber_siem.bridge.NezhaBridge
import xin.ctkqiang.nezha_cyber_siem.ui.theme.*

private val honeypotPorts = listOf(
    22 to "SSH", 23 to "Telnet", 3306 to "MySQL", 6379 to "Redis",
    8080 to "HTTP", 8443 to "HTTPS", 5432 to "PG", 27017 to "Mongo", 9000 to "QuestDB"
)

@Composable
fun HoneypotScreen(bridge: NezhaBridge) {
    val honeypots by bridge.honeypots.collectAsState()

    LazyColumn(
        Modifier.fillMaxSize().background(Bg).padding(horizontal = 16.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp),
        contentPadding = PaddingValues(vertical = 16.dp)
    ) {
        item {
            Text("蜜罐监控", style = MaterialTheme.typography.headlineMedium, color = Text)
        }

        item {
            Row(
                Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                honeypotPorts.forEach { (port, svc) ->
                    Card(
                        Modifier.weight(1f).height(56.dp),
                        shape = RoundedCornerShape(14.dp),
                        colors = CardDefaults.cardColors(containerColor = Card)
                    ) {
                        Column(Modifier.fillMaxSize(), horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center) {
                            Text("$port", color = Strawberry, fontWeight = FontWeight.Bold, fontFamily = FontFamily.Monospace)
                            Text(svc, color = Muted, style = MaterialTheme.typography.labelSmall)
                        }
                    }
                }
            }
        }

        item {
            Text("攻击者会话", style = MaterialTheme.typography.titleMedium, color = Text)
        }

        if (honeypots.isEmpty()) {
            item {
                Card(
                    Modifier.fillMaxWidth().height(100.dp),
                    shape = RoundedCornerShape(20.dp),
                    colors = CardDefaults.cardColors(containerColor = Card.copy(alpha = 0.5f))
                ) {
                    Box(Modifier.fillMaxSize(), contentAlignment = Alignment.Center) {
                        Text("暂无蜜罐命中 — 蜜罐正在 9 个端口上监听", color = Muted)
                    }
                }
            }
        }

        items(honeypots.reversed().take(30).size) { i ->
            val h = honeypots.reversed()[i]
            Card(
                Modifier.fillMaxWidth(),
                shape = RoundedCornerShape(14.dp),
                colors = CardDefaults.cardColors(containerColor = Card)
            ) {
                Row(Modifier.padding(12.dp), verticalAlignment = Alignment.CenterVertically) {
                    Column(Modifier.width(100.dp)) {
                        Text(h.attackerIp, color = Coral, fontWeight = FontWeight.Bold, fontFamily = FontFamily.Monospace, style = MaterialTheme.typography.bodyMedium)
                        Text(":${h.port}", color = Lilac, fontFamily = FontFamily.Monospace, style = MaterialTheme.typography.labelSmall)
                    }
                    Spacer(Modifier.width(8.dp))
                    Text(h.payload, color = Text, maxLines = 2, style = MaterialTheme.typography.bodyMedium, modifier = Modifier.weight(1f), fontFamily = FontFamily.Monospace)
                    Text(h.timestamp, color = Muted, style = MaterialTheme.typography.labelSmall)
                }
            }
        }

        item { Spacer(Modifier.height(80.dp)) }
    }
}

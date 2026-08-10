package xin.ctkqiang.nezha_cyber_siem.ui.screen

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import xin.ctkqiang.nezha_cyber_siem.ui.theme.*

@Composable
fun SecurityScreen() {
    var selectedMode by remember { mutableIntStateOf(3) }

    LazyColumn(
        Modifier.fillMaxSize().background(Bg).padding(horizontal = 16.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp),
        contentPadding = PaddingValues(vertical = 16.dp)
    ) {
        item {
            Text("应用安全", style = MaterialTheme.typography.headlineMedium, color = Text)
        }

        item { Text("扫描模式", style = MaterialTheme.typography.titleMedium, color = Text) }

        item {
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                listOf(
                    "SBOM/CVE" to 0, "Webshell" to 1, "Shellcode" to 2, "全面扫描" to 3
                ).forEach { (name, mode) ->
                    FilterChip(
                        selected = selectedMode == mode,
                        onClick = { selectedMode = mode },
                        label = { Text(name, style = MaterialTheme.typography.bodySmall) },
                        colors = FilterChipDefaults.filterChipColors(
                            selectedContainerColor = Strawberry.copy(alpha = 0.15f),
                            containerColor = Card
                        )
                    )
                }
            }
        }

        item {
            Button(
                onClick = { },
                Modifier.fillMaxWidth().height(48.dp),
                shape = RoundedCornerShape(20.dp),
                colors = ButtonDefaults.buttonColors(containerColor = Strawberry)
            ) {
                Text("开始扫描", color = Color.White, fontWeight = FontWeight.Bold)
            }
        }

        item {
            Card(
                Modifier.fillMaxWidth().height(120.dp),
                shape = RoundedCornerShape(20.dp),
                colors = CardDefaults.cardColors(containerColor = Card)
            ) {
                Box(Modifier.fillMaxSize(), contentAlignment = Alignment.Center) {
                    Column(horizontalAlignment = Alignment.CenterHorizontally) {
                        Text("选择扫描模式并点击开始扫描", color = Muted)
                    }
                }
            }
        }

        item { Spacer(Modifier.height(80.dp)) }
    }
}

package xin.ctkqiang.nezha_cyber_siem.ui.navigation

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import xin.ctkqiang.nezha_cyber_siem.bridge.NezhaBridge
import xin.ctkqiang.nezha_cyber_siem.ui.screen.*
import xin.ctkqiang.nezha_cyber_siem.ui.theme.*

data class BottomNavItem(
    val label: String,
    val icon: ImageVector,
    val route: String
)

val navItems = listOf(
    BottomNavItem("仪表盘", Icons.Default.Dashboard, "dashboard"),
    BottomNavItem("监控", Icons.Default.Monitor, "monitor"),
    BottomNavItem("蜜罐", Icons.Default.BugReport, "honeypot"),
    BottomNavItem("安全", Icons.Default.Security, "security"),
    BottomNavItem("设置", Icons.Default.Settings, "settings")
)

@Composable
fun AppNavigation(bridge: NezhaBridge) {
    var selectedTab by remember { mutableIntStateOf(0) }

    Scaffold(
        containerColor = Bg,
        bottomBar = {
            NavigationBar(
                containerColor = Sheet,
                tonalElevation = 0.dp
            ) {
                navItems.forEachIndexed { index, item ->
                    NavigationBarItem(
                        selected = selectedTab == index,
                        onClick = { selectedTab = index },
                        icon = {
                            Icon(
                                item.icon,
                                contentDescription = item.label,
                                tint = if (selectedTab == index) Strawberry else Muted,
                                modifier = Modifier.size(if (selectedTab == index) 26.dp else 22.dp)
                            )
                        },
                        label = {
                            Text(
                                item.label,
                                fontSize = 10.sp,
                                color = if (selectedTab == index) Strawberry else Muted,
                                fontWeight = if (selectedTab == index) FontWeight.Bold else FontWeight.Normal
                            )
                        },
                        colors = NavigationBarItemDefaults.colors(
                            indicatorColor = Selected
                        )
                    )
                }
            }
        }
    ) { innerPadding ->
        Box(Modifier.padding(innerPadding)) {
            when (selectedTab) {
                0 -> DashboardScreen(bridge)
                1 -> MonitorScreen(bridge)
                2 -> HoneypotScreen(bridge)
                3 -> SecurityScreen()
                4 -> SettingsScreen(bridge)
            }
        }
    }
}

package xin.ctkqiang.nezha_cyber_siem

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import xin.ctkqiang.nezha_cyber_siem.ui.navigation.AppNavigation
import xin.ctkqiang.nezha_cyber_siem.ui.theme.NezhaGuardTheme

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()

        val app = application as NezhaGuardApp

        setContent {
            NezhaGuardTheme {
                AppNavigation(bridge = app.bridge)
            }
        }
    }
}

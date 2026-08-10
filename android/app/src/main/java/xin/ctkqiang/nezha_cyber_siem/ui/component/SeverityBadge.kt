package xin.ctkqiang.nezha_cyber_siem.ui.component

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import xin.ctkqiang.nezha_cyber_siem.ui.theme.*

@Composable
fun SeverityBadge(severity: String) {
    val bgColor = when (severity) {
        "严重" -> CritColor
        "错误" -> ErrorColor
        "警告" -> WarnColor
        else   -> InfoColor
    }
    Text(
        text = severity,
        modifier = Modifier
            .clip(RoundedCornerShape(50))
            .background(bgColor)
            .padding(horizontal = 8.dp, vertical = 2.dp),
        color = Color.White,
        fontSize = 11.sp,
        fontWeight = FontWeight.Bold
    )
}

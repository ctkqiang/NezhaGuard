package xin.ctkqiang.nezha_cyber_siem.ui.theme

import android.app.Activity
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.SideEffect
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.platform.LocalView
import androidx.core.view.WindowCompat

private val DarkColorScheme = darkColorScheme(
    primary = Strawberry,
    onPrimary = androidx.compose.ui.graphics.Color.White,
    primaryContainer = Strawberry.copy(alpha = 0.12f),
    secondary = Lilac,
    tertiary = Mint,
    background = Bg,
    surface = Sheet,
    surfaceVariant = Card,
    onBackground = Text,
    onSurface = Text,
    onSurfaceVariant = Muted,
    outline = Border,
    outlineVariant = BorderHover,
    error = Cherry,
    errorContainer = Cherry.copy(alpha = 0.12f),
)

@Composable
fun NezhaGuardTheme(content: @Composable () -> Unit) {
    val colorScheme = DarkColorScheme
    val view = LocalView.current
    if (!view.isInEditMode) {
        SideEffect {
            val window = (view.context as Activity).window
            window.statusBarColor = Bg.toArgb()
            window.navigationBarColor = Sheet.toArgb()
            WindowCompat.getInsetsController(window, view).isAppearanceLightStatusBars = false
        }
    }
    MaterialTheme(
        colorScheme = colorScheme,
        typography = NezhaGuardTypography,
        content = content
    )
}

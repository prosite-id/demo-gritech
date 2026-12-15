package id.gritech.app.ui.theme

import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color

private val Brand = Color(0xFF0E9F8E)
private val BrandDark = Color(0xFF0B6F63)

private val Light = lightColorScheme(primary = BrandDark, secondary = Brand)
private val Dark = darkColorScheme(primary = Brand, secondary = BrandDark)

@Composable
fun GritechTheme(darkTheme: Boolean = isSystemInDarkTheme(), content: @Composable () -> Unit) {
    MaterialTheme(colorScheme = if (darkTheme) Dark else Light, content = content)
}

package com.android.desktoplauncher

import android.content.Context
import android.os.Build
import java.io.File
import java.io.PrintWriter
import java.io.StringWriter
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * Writes every crash of the launcher to a text file, so it can be sent for diagnosis without adb:
 *   /sdcard/Download/DesktopLauncher_crash.txt   (and a copy in the app's own files folder)
 */
object CrashLog {
    fun install(c: Context) {
        val old = Thread.getDefaultUncaughtExceptionHandler()
        Thread.setDefaultUncaughtExceptionHandler { t, e ->
            try {
                val sw = StringWriter()
                e.printStackTrace(PrintWriter(sw))
                val head = "==== ${SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.US).format(Date())}  thread=${t.name}  " +
                    "process=${c.packageName}  Android ${Build.VERSION.RELEASE} (SDK ${Build.VERSION.SDK_INT})  ${Build.MODEL}\n"
                val text = head + sw.toString() + "\n"
                val targets = listOfNotNull(
                    File("/sdcard/Download/DesktopLauncher_crash.txt"),
                    c.getExternalFilesDir(null)?.let { File(it, "crash.txt") },
                    File(c.filesDir, "crash.txt")
                )
                for (f in targets) try { f.parentFile?.mkdirs(); f.appendText(text) } catch (_: Throwable) {}
            } catch (_: Throwable) {}
            old?.uncaughtException(t, e)
        }
    }
}

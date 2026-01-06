package com.example.dynamic_app_icon

import android.content.ComponentName
import android.content.Intent
import android.content.pm.PackageManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.util.Log

class MainActivity : FlutterActivity() {

    private val CHANNEL = "dynamic_icon"

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "changeIcon") {

                    val activeAliasName = call.arguments as String
                    val pm = packageManager

                     Log.d("MainActivity", "$activeAliasName")

                    // List of all your activity-alias names from AndroidManifest
                    val allAliases = listOf(
                        "IconDefault",
                        "IconAlter",
                        "IconButterfly",
                        "IconClassic",
                        "IconColor",
                        "IconGradient",
                        "IconNature",
                        "IconWater"
                    )

                    for (alias in allAliases) {
                        val componentName = ComponentName(packageName, "$packageName.$alias")
                        
                        if (alias == activeAliasName) {
                            // Enable the selected one
                            pm.setComponentEnabledSetting(
                                componentName,
                                PackageManager.COMPONENT_ENABLED_STATE_ENABLED,
                                PackageManager.DONT_KILL_APP
                            )
                        } else {
                            // Disable all others
                            pm.setComponentEnabledSetting(
                                componentName,
                                PackageManager.COMPONENT_ENABLED_STATE_DISABLED,
                                PackageManager.DONT_KILL_APP
                            )
                        }
                    }


                    

                    result.success(true)
                }
            }
    }
}

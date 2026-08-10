package xin.ctkqiang.nezha_cyber_siem

import android.app.Application
import xin.ctkqiang.nezha_cyber_siem.bridge.NezhaBridge

class NezhaGuardApp : Application() {
    lateinit var bridge: NezhaBridge
        private set

    override fun onCreate() {
        super.onCreate()
        bridge = NezhaBridge()
        bridge.init()
    }
}

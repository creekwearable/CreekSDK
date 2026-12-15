//
//  AppDelegate.swift
//  CreekSDKDemo
//
//  Created by bean on 2023/6/27.
//

import UIKit
import BackgroundTasks
import CreekSDK
import AVFAudio
import Flutter
import FlutterPluginRegistrant
import protocol_channel
//import IQKeyboardManagerSwift



@main
class AppDelegate: UIResponder, UIApplicationDelegate ,UNUserNotificationCenterDelegate, IDOBridgeDelegate{
   func listenStatusNotification(status: protocol_channel.IDOStatusNotification) {
      
   }
   
   func listenDeviceNotification(model: protocol_channel.IDODeviceNotificationModel) {
      
   }
   
   func checkDeviceBindState(macAddress: String) -> Bool {
      return false
   }
   
   func listenWaitingOtaDevice(otaDevice: protocol_channel.IDOOtaDeviceModel) {
      
   }
   
    
    var window: UIWindow?
    private var idoEngine: FlutterEngine?
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
//        let controller = ViewController()
        window = UIWindow(frame: UIScreen.main.bounds)
        window!.rootViewController = ExampleProvider.systemStyle()
        window?.makeKeyAndVisible()
        FindPhoneManager.shared.setupAudioSession()
        initializeIDO()
        
    
//        IQKeyboardManager.shared.enable = true
        return true
    }
   
   private func initializeIDO() {
     
       let engine = FlutterEngine(name: "io.flutter", project: nil)
     
       guard engine.run(withEntrypoint: nil) else {
           NSLog("IDO Flutter engine failed to start")
           return
       }
       idoEngine = engine
       GeneratedPluginRegistrant.register(with: engine)
       sdk.bridge.setupBridge(delegate: self, logType: .debug)

   }
   
   func applicationDidEnterBackground(_ application: UIApplication) {
      print("Cut to background")
      CreekInterFace.instance.monitorPhone()
   }
   
   func applicationWillEnterForeground(_ application: UIApplication) {
      FindPhoneManager.shared.stopRing()
   }
   
   
    
}


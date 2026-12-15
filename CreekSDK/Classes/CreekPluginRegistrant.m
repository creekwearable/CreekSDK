//
//  Generated file. Do not edit.
//

// clang-format off

#import "CreekPluginRegistrant.h"

#if __has_include(<azure_speech/AzureSpeechPlugin.h>)
#import <azure_speech/AzureSpeechPlugin.h>
#else
@import azure_speech;
#endif

#if __has_include(<connectivity_plus/ConnectivityPlusPlugin.h>)
#import <connectivity_plus/ConnectivityPlusPlugin.h>
#else
@import connectivity_plus;
#endif

#if __has_include(<creek_blue_manage/CreekBlueManagePlugin.h>)
#import <creek_blue_manage/CreekBlueManagePlugin.h>
#else
@import creek_blue_manage;
#endif

#if __has_include(<creek_ffmpeg_kit_flutter/FFmpegKitFlutterPlugin.h>)
#import <creek_ffmpeg_kit_flutter/FFmpegKitFlutterPlugin.h>
#else
@import creek_ffmpeg_kit_flutter;
#endif

#if __has_include(<creek_gnss_algorithm/CreekGnssAlgorithmPlugin.h>)
#import <creek_gnss_algorithm/CreekGnssAlgorithmPlugin.h>
#else
@import creek_gnss_algorithm;
#endif

#if __has_include(<creek_index_convert/CreekIndexConvertPlugin.h>)
#import <creek_index_convert/CreekIndexConvertPlugin.h>
#else
@import creek_index_convert;
#endif

#if __has_include(<creek_voice_assistant/CreekVoiceAssistantPlugin.h>)
#import <creek_voice_assistant/CreekVoiceAssistantPlugin.h>
#else
@import creek_voice_assistant;
#endif

#if __has_include(<device_calendar/DeviceCalendarPlugin.h>)
#import <device_calendar/DeviceCalendarPlugin.h>
#else
@import device_calendar;
#endif

#if __has_include(<device_info_plus/FPPDeviceInfoPlusPlugin.h>)
#import <device_info_plus/FPPDeviceInfoPlusPlugin.h>
#else
@import device_info_plus;
#endif

#if __has_include(<flutter_creek_blue_plus/FlutterCreekBluePlusPlugin.h>)
#import <flutter_creek_blue_plus/FlutterCreekBluePlusPlugin.h>
#else
@import flutter_creek_blue_plus;
#endif

#if __has_include(<flutter_creek_contacts/FlutterContactsPlugin.h>)
#import <flutter_creek_contacts/FlutterContactsPlugin.h>
#else
@import flutter_creek_contacts;
#endif

#if __has_include(<flutter_timezone/FlutterTimezonePlugin.h>)
#import <flutter_timezone/FlutterTimezonePlugin.h>
#else
@import flutter_timezone;
#endif

#if __has_include(<image_clipper/ImageClipperPlugin.h>)
#import <image_clipper/ImageClipperPlugin.h>
#else
@import image_clipper;
#endif

#if __has_include(<package_info_plus/FPPPackageInfoPlusPlugin.h>)
#import <package_info_plus/FPPPackageInfoPlusPlugin.h>
#else
@import package_info_plus;
#endif

#if __has_include(<path_provider_foundation/PathProviderPlugin.h>)
#import <path_provider_foundation/PathProviderPlugin.h>
#else
@import path_provider_foundation;
#endif

#if __has_include(<permission_handler_apple/PermissionHandlerPlugin.h>)
#import <permission_handler_apple/PermissionHandlerPlugin.h>
#else
@import permission_handler_apple;
#endif

#if __has_include(<record_ios/RecordIosPlugin.h>)
#import <record_ios/RecordIosPlugin.h>
#else
@import record_ios;
#endif

#if __has_include(<shared_preferences_foundation/SharedPreferencesPlugin.h>)
#import <shared_preferences_foundation/SharedPreferencesPlugin.h>
#else
@import shared_preferences_foundation;
#endif

#if __has_include(<sqflite_darwin/SqflitePlugin.h>)
#import <sqflite_darwin/SqflitePlugin.h>
#else
@import sqflite_darwin;
#endif

@implementation CreekPluginRegistrant

+ (void)registerWithRegistry:(NSObject<FlutterPluginRegistry>*)registry {
  [AzureSpeechPlugin registerWithRegistrar:[registry registrarForPlugin:@"AzureSpeechPlugin"]];
  [ConnectivityPlusPlugin registerWithRegistrar:[registry registrarForPlugin:@"ConnectivityPlusPlugin"]];
  [CreekBlueManagePlugin registerWithRegistrar:[registry registrarForPlugin:@"CreekBlueManagePlugin"]];
  [FFmpegKitFlutterPlugin registerWithRegistrar:[registry registrarForPlugin:@"FFmpegKitFlutterPlugin"]];
  [CreekGnssAlgorithmPlugin registerWithRegistrar:[registry registrarForPlugin:@"CreekGnssAlgorithmPlugin"]];
  [CreekIndexConvertPlugin registerWithRegistrar:[registry registrarForPlugin:@"CreekIndexConvertPlugin"]];
  [CreekVoiceAssistantPlugin registerWithRegistrar:[registry registrarForPlugin:@"CreekVoiceAssistantPlugin"]];
  [DeviceCalendarPlugin registerWithRegistrar:[registry registrarForPlugin:@"DeviceCalendarPlugin"]];
  [FPPDeviceInfoPlusPlugin registerWithRegistrar:[registry registrarForPlugin:@"FPPDeviceInfoPlusPlugin"]];
  [FlutterCreekBluePlusPlugin registerWithRegistrar:[registry registrarForPlugin:@"FlutterCreekBluePlusPlugin"]];
  [FlutterContactsPlugin registerWithRegistrar:[registry registrarForPlugin:@"FlutterContactsPlugin"]];
  [FlutterTimezonePlugin registerWithRegistrar:[registry registrarForPlugin:@"FlutterTimezonePlugin"]];
  [ImageClipperPlugin registerWithRegistrar:[registry registrarForPlugin:@"ImageClipperPlugin"]];
  [FPPPackageInfoPlusPlugin registerWithRegistrar:[registry registrarForPlugin:@"FPPPackageInfoPlusPlugin"]];
  [PathProviderPlugin registerWithRegistrar:[registry registrarForPlugin:@"PathProviderPlugin"]];
  [PermissionHandlerPlugin registerWithRegistrar:[registry registrarForPlugin:@"PermissionHandlerPlugin"]];
  [RecordIosPlugin registerWithRegistrar:[registry registrarForPlugin:@"RecordIosPlugin"]];
  [SharedPreferencesPlugin registerWithRegistrar:[registry registrarForPlugin:@"SharedPreferencesPlugin"]];
  [SqflitePlugin registerWithRegistrar:[registry registrarForPlugin:@"SqflitePlugin"]];
}

@end

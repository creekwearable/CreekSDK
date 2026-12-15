#ifdef __OBJC__
#import <UIKit/UIKit.h>
#else
#ifndef FOUNDATION_EXPORT
#if defined(__cplusplus)
#define FOUNDATION_EXPORT extern "C"
#else
#define FOUNDATION_EXPORT extern
#endif
#endif
#endif

#import "CreekPluginRegistrant.h"

FOUNDATION_EXPORT double CreekSDKVersionNumber;
FOUNDATION_EXPORT const unsigned char CreekSDKVersionString[];


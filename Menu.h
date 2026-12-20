#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>
#import <r16menu/Headers/r16Menu.h>
#import <r16menu/Headers/MenuHelpers.h>

// r16Menu shared instance
r16Menu *menu = [r16Menu sharedInstance];

// Color helpers
#ifndef rgb
#define rgb(rgbValue) [UIColor \
    colorWithRed:((float)((rgbValue & 0xFF0000) >> 16))/255.0 \
    green:((float)((rgbValue & 0xFF00) >> 8))/255.0 \
    blue:((float)(rgbValue & 0xFF))/255.0 alpha:1.0]
#endif

#ifndef rgba
#define rgba(rgbValue,a) [UIColor \
    colorWithRed:((float)((rgbValue & 0xFF0000) >> 16))/255.0 \
    green:((float)((rgbValue & 0xFF00) >> 8))/255.0 \
    blue:((float)(rgbValue & 0xFF))/255.0 alpha:a]
#endif

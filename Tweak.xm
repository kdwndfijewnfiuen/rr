#import "Menu.h"
#import <UIKit/UIKit.h>

static NSString * const kTargetBundleID = @"com.Level5.YWP";

static void addPatches(void) {
    // Fixed patches transcribed from the supplied HTML.
    [menu addPatch:@"HP" description:@"HP-related patch"
           offsets:@[@"0xF1680"] hexPatches:@[@"0x49010A4B"]];

    [menu addPatch:@"無敵" description:@""
           offsets:@[@"0x14BCA04"] hexPatches:@[@"0xE0031FAA"]];

    [menu addPatch:@"即技" description:@""
           offsets:@[@"0xA6D280"] hexPatches:@[@"0xE103261E"]];

    [menu addPatch:@"即フィーバー" description:@""
           offsets:@[@"0x10789FC"] hexPatches:@[@"0xE8031F2A"]];

    [menu addPatch:@"ボーナス玉" description:@""
           offsets:@[@"0x17C7968"] hexPatches:@[@"0x3F00086B"]];

    [menu addPatch:@"妖怪ドロップ無効" description:@""
           offsets:@[@"0x85867C"] hexPatches:@[@"0x00008052"]];

    [menu addPatch:@"ステージ直線" description:@""
           offsets:@[@"0x1162F90"] hexPatches:@[@"0xE203271E"]];

    [menu addPatch:@"リザルトスキップ" description:@""
           offsets:@[@"0x14AE648"] hexPatches:@[@"0x1F040071"]];

    [menu addPatch:@"レベルアップ画面スキップ" description:@""
           offsets:@[@"0x8A5F0"] hexPatches:@[@"0xC7050014"]];

    [menu addPatch:@"クリアタイム約10秒" description:@""
           offsets:@[@"0x33FAA0", @"0x33FAE0", @"0x33FB20",
                     @"0x33FB60", @"0x33FBA0", @"0x33FDA4"]
        hexPatches:@[@"0x420180D2", @"0x420180D2", @"0x420180D2",
                     @"0x420180D2", @"0x420180D2", @"0x420180D2"]];

    [menu addPatch:@"でかぷに" description:@""
           offsets:@[@"0x1F8FD8", @"0x1F9664"]
        hexPatches:@[@"0x790080D2", @"0x7A0080D2"]];

    // HTML's initial same-type selection is index 0 => MOVZ X27, #3.
    [menu addPatch:@"同じ色" description:@"初期選択：赤"
           offsets:@[@"0x1F8FE4", @"0x1F9668"]
        hexPatches:@[@"0x7B0080D2", @"0x7B0080D2"]];

    // Dynamic controls are exposed with the same initial values as the HTML.
    // Their live patch regeneration is intentionally marked as a follow-up item
    // because r16Menu's public API in the supplied template has no value-change
    // callback; silently pretending these sliders are live would be misleading.
    [menu addSlider:@"倍速（設定値）" description:@"HTML初期値：2"
       initialValue:2.0 minValue:1.0 maxValue:5.0];

    [menu addSlider:@"遅延（設定値）" description:@"HTML初期値：20"
       initialValue:20.0 minValue:5.0 maxValue:55.0];

    [menu addSlider:@"ダメージ段階（設定値）" description:@"HTML初期値：14"
       initialValue:14.0 minValue:1.0 maxValue:17.0];
}

static void startMenu(void) {
    menu.socialShareMessage = @"PuniYWP Mod Menu";
    r16Theme.baseColor = rgba(0x168BFF, 0.95);
    [menu closeTaps:1 width:290 maxVisableToggles:6
              title:@"Puni YWP" credits:@"r16Menu port"];
    addPatches();
}

static void didFinishLaunching(CFNotificationCenterRef center,
                               void *observer,
                               CFStringRef name,
                               const void *object,
                               CFDictionaryRef info) {
    timer(1.0) {
        startMenu();
    });
}

static void launchEvent(void) {
    CFNotificationCenterAddObserver(
        CFNotificationCenterGetLocalCenter(), NULL, &didFinishLaunching,
        (CFStringRef)UIApplicationDidFinishLaunchingNotification, NULL,
        CFNotificationSuspensionBehaviorDrop);
}

__attribute__((constructor))
static void initialize(void) {
    launchEvent();
}

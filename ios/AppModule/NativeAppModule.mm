#import "NativeAppModule.h"
#import "NativeTurboModuleDemo-Swift.h"

@implementation NativeTurboModuleDemo
RCT_EXPORT_MODULE()

- (NSString *)generateText {
  return [NativeAppModule generateText];
}

- (void)scheduleTimer:(double)seconds {
  [NativeAppModule scheduleTimerWithSeconds:seconds];
}

- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params
{
    return std::make_shared<facebook::react::NativeNativeTurboModuleDemoSpecJSI>(params);
}

@end

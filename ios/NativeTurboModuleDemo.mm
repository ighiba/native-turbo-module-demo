#import "NativeTurboModuleDemo.h"
#import "NativeTurboModuleDemo-Swift.h"

@implementation NativeTurboModuleDemo
RCT_EXPORT_MODULE()

- (NSNumber *)multiply:(double)a b:(double)b {
    NSNumber *result = @(a * b);

    return result;
}

- (NSString *)generateText {
  return [NativeTextGenerator generateText];
}

- (void)scheduleTimer:(double)seconds {
  [[NativeTimer shared] scheduleTimerWithSeconds:(NSInteger)seconds];
}

- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params
{
    return std::make_shared<facebook::react::NativeNativeTurboModuleDemoSpecJSI>(params);
}

@end

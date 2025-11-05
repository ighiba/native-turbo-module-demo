#import "NativeAppEvents.h"

@implementation NativeTurboModuleDemo (BridgeEvents)

- (instancetype)init {
  self = [super init];
  if (self) {
    NativeAppEvents.shared.bridge = self;
  }
  return self;
}

- (void)emitOnTimerFired {
  [super emitEmitOnTimerFired];
}

@end

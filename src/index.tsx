import { NativeTurboModule } from './NativeNativeTurboModuleDemo';

export function generateText(): string {
  return NativeTurboModule.generateText();
}

export function scheduleTimer(seconds: number): void {
  NativeTurboModule.scheduleTimer(seconds);
}

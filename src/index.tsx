import NativeTurboModuleDemo from './NativeNativeTurboModuleDemo';

export function multiply(a: number, b: number): number {
  return NativeTurboModuleDemo.multiply(a, b);
}

export function generateText(): string {
  return NativeTurboModuleDemo.generateText();
}

export function scheduleTimer(seconds: number): void {
  NativeTurboModuleDemo.scheduleTimer(seconds);
}

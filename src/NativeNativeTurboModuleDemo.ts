import type { TurboModule } from 'react-native';
import { TurboModuleRegistry } from 'react-native';

export interface Spec extends TurboModule {
  multiply(a: number, b: number): number;

  /** Returns generated text */
  generateText(): string;

  /** Schedules a timer for the given number of seconds */
  scheduleTimer(seconds: number): void;
}

export default TurboModuleRegistry.getEnforcing<Spec>('NativeTurboModuleDemo');

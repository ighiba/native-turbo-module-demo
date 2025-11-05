import type { TurboModule } from 'react-native';
import { TurboModuleRegistry } from 'react-native';

import type { EventEmitter } from 'react-native/Libraries/Types/CodegenTypes';

export interface Spec extends TurboModule {
  /** Emits when the timer fires */
  readonly emitOnTimerFired: EventEmitter<void>;

  /** Schedules a timer for the given number of seconds */
  scheduleTimer(seconds: number): void;

  /** Generates a static string for demo purposes */
  generateText(): string;
}

const NativeTurboModuleDemo = TurboModuleRegistry.getEnforcing<Spec>(
  'NativeTurboModuleDemo'
);

export const NativeTurboModule = {
  emitOnTimerFired: NativeTurboModuleDemo.emitOnTimerFired,
  scheduleTimer: NativeTurboModuleDemo.scheduleTimer,
  generateText: NativeTurboModuleDemo.generateText,
};

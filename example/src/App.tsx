import { Text, View, StyleSheet, Button, Alert } from 'react-native';
import { NativeTurboModule } from '../../src/NativeNativeTurboModuleDemo';
import React from 'react';

export default function App() {
  const [nativeText, setNativeText] = React.useState(
    NativeTurboModule.generateText()
  );

  return (
    <View style={styles.container}>
      <Text style={styles.text}>
        Native text: {'\n\n'}
        {nativeText}
      </Text>
      <Button
        title="Generate text"
        onPress={() => setNativeText(NativeTurboModule.generateText())}
      />
      <Button
        title="Schedule native timer (1 second)"
        onPress={() => NativeTurboModule.scheduleTimer(1)}
      />
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, alignItems: 'center', justifyContent: 'center' },
  text: {
    fontSize: 16,
    color: 'black',
    textAlign: 'center',
  },
});

NativeTurboModule.emitOnTimerFired(() => {
  Alert.alert('Native timer fired');
});

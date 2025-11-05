import { Text, View, StyleSheet, Button } from 'react-native';
import { generateText, scheduleTimer } from 'native-turbo-module-demo';
import React from 'react';

export default function App() {
  const [nativeText, setNativeText] = React.useState(generateText());

  return (
    <View style={styles.container}>
      <Text style={styles.text}>
        Native text: {'\n\n'}
        {nativeText}
      </Text>
      <Button
        title="Generate text"
        onPress={() => setNativeText(generateText())}
      />
      <Button
        title="Schedule timer (1 second)"
        onPress={() => scheduleTimer(1)}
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

/**
 * Energy Tracker App
 * Track, analyze, and reduce your energy consumption
 * 
 * @format
 */

import React, { useEffect } from 'react';
import { StatusBar, StyleSheet, View, ActivityIndicator } from 'react-native';
import { SafeAreaProvider } from 'react-native-safe-area-context';
import { EnergyProvider, useEnergy } from './src/context/EnergyContext';
import { ThemeProvider, useTheme } from './src/context/ThemeContext';
import { HouseholdProvider } from './src/context/HouseholdContext';
import AppNavigator from './src/navigation/AppNavigator';
import { initializeTts } from './src/utils/voice';

function AppContent() {
  const { isLoading } = useEnergy();
  const { theme } = useTheme();

  useEffect(() => {
    // Initialize text-to-speech on app start
    initializeTts();
  }, []);

  if (isLoading) {
    return (
      <View style={[styles.loadingContainer, { backgroundColor: theme.colors.background }]}>
        <ActivityIndicator size="large" color={theme.colors.primary} />
      </View>
    );
  }

  return (
    <>
      <StatusBar 
        barStyle={theme.isDark ? 'light-content' : 'dark-content'} 
        backgroundColor={theme.colors.background}
      />
      <AppNavigator />
    </>
  );
}

function App() {
  return (
    <SafeAreaProvider>
      <ThemeProvider>
        <HouseholdProvider>
          <EnergyProvider>
            <AppContent />
          </EnergyProvider>
        </HouseholdProvider>
      </ThemeProvider>
    </SafeAreaProvider>
  );
}

const styles = StyleSheet.create({
  loadingContainer: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    backgroundColor: '#f5f5f5',
  },
});

export default App;

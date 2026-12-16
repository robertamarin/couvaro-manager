import type { CapacitorConfig } from "@capacitor/cli";

/**
 * Couvaro Manager, published on the App Store by OKRA Labs LLC.
 * The app opens on the company sign-in screen in www/. Each company's tools are live websites on a
 * couvaro.com address, so they update without an App Store release.
 */
const config: CapacitorConfig = {
  appId: "com.couvaro.manager",
  appName: "Couvaro Manager",
  webDir: "www",
  appendUserAgent: "CouvaroManager/1",
  server: { errorPath: "offline.html", allowNavigation: ["couvaro.com", "*.couvaro.com"] },
  ios: { contentInset: "always", backgroundColor: "#0d0c0a", preferredContentMode: "mobile" },
  plugins: {
    CapacitorHttp: { enabled: true },
    SplashScreen: { launchShowDuration: 500, backgroundColor: "#0d0c0a", showSpinner: false },
  },
};

export default config;

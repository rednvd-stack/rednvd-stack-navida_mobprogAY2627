# navida_mobprog

## Lab Activity 0: Discussion

During setup, Gradle failed to configure the Android project with a `[CXX1101]` error because the NDK folder (`28.2.13676358`) was incomplete and missing its `source.properties` file. Running `flutter clean` from the default Windows system directory instead of the project root also triggered a `No pubspec.yaml file found` error. To fix these issues, I deleted the corrupted NDK directory via PowerShell, reinstalled it cleanly using `sdkmanager.bat` with the `--%` stop-parsing token so Windows would not split the package name, ran `flutter clean` inside the actual project folder, and restarted the Java Language Server workspace in VS Code.

Resolving these errors showed how closely Flutter depends on underlying native tools like Gradle, Java, and the Android SDK/NDK to build cross-platform apps. Moving forward, I will always run `flutter doctor` to verify dependencies first, maintain a stable connection during large SDK downloads, and execute CLI commands strictly inside the project root directory.
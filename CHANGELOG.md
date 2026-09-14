## 1.1.0 - 2026-09-14

* Replace both `jcenter()` repositories in the Android plugin with `mavenCentral()`.
* Update the Android plugin's compile and target SDK versions from 34 to 36.
* Update the Android plugin's Android Gradle Plugin from 3.5.0 to 8.9.1 for SDK 36 support, and its Gradle wrapper from 5.6.2 to 8.11.1. Android builds now require JDK 17.
* Remove the Android manifest's legacy `package` attribute; use the existing Gradle `namespace` for AGP 8 compatibility.

## 0.0.1

* TODO: Describe initial release.

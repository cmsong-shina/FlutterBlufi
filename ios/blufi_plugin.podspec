#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint blufi_plugin.podspec' to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'blufi_plugin'
  s.version          = '1.2.0'
  s.summary          = 'A new Flutter plugin.'
  s.description      = <<-DESC
A new Flutter plugin.
                       DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Vconnex' => 'email@example.com' }
  s.source           = { :path => '.' }
  s.source_files = 'blufi_plugin/Sources/blufi_plugin/**/*.{h,m}'
  s.public_header_files = 'blufi_plugin/Sources/blufi_plugin/include/blufi_plugin/*.h'
  s.dependency 'Flutter'
  s.dependency 'OpenSSL-Universal', '3.6.3000'
  s.platform = :ios, '13.0'
  s.frameworks = 'CoreBluetooth', 'CoreLocation', 'SystemConfiguration'
  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'HEADER_SEARCH_PATHS' => '$(inherited) "$(PODS_TARGET_SRCROOT)/blufi_plugin/Sources/blufi_plugin/include/blufi_plugin" "$(PODS_TARGET_SRCROOT)/blufi_plugin/Sources/blufi_plugin/BlufiLibrary" "$(PODS_TARGET_SRCROOT)/blufi_plugin/Sources/blufi_plugin/BlufiLibrary/Data" "$(PODS_TARGET_SRCROOT)/blufi_plugin/Sources/blufi_plugin/BlufiLibrary/Security" "$(PODS_TARGET_SRCROOT)/blufi_plugin/Sources/blufi_plugin/ESPAPPResources"'
  }
end

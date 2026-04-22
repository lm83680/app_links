#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint app_links.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'app_links'
  s.version          = '0.0.1'
  s.summary          = 'Android, iOS, and OHOS app links handler for Flutter.'
  s.description      = <<-DESC
App Links, Universal Links, and custom URL scheme handler for Flutter.
                       DESC
  s.homepage         = 'https://github.com/llfbandit/app_links'
  s.license          = { :file => '../LICENSE' }
  s.author           = 'app_links contributors'
  s.source           = { :path => '.' }
  s.source_files = 'Classes/**/*'
  s.dependency 'Flutter'
  s.platform = :ios, '12.0'

  # Flutter.framework 不包含 i386 架构切片。
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'

  # s.resource_bundles = {'app_links_privacy' => ['Resources/PrivacyInfo.xcprivacy']}
end

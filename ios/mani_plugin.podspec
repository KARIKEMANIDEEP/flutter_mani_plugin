Pod::Spec.new do |s|
  s.name             = 'mani_plugin'
  s.version          = '0.0.1'
  s.summary          = 'A Flutter plugin to monitor battery health including level, charging status, temperature, and health status.'
  s.description      = <<-DESC
A Flutter plugin that provides battery health monitoring for Android and iOS.
Features include battery level, charging status, temperature (Android only),
and battery health status (Android only).
                       DESC
  s.homepage         = 'https://github.com/yourusername/mani_plugin'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Mani' => 'your@email.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/**/*'
  s.dependency 'Flutter'
  s.platform         = :ios, '12.0'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version    = '5.0'
end
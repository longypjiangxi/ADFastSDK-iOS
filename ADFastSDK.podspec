Pod::Spec.new do |s|
  s.name             = 'ADFastSDK'
  s.version          = '1.8.1'
  s.summary          = 'ADFast attribution SDK for iOS: install reporting and SKAdNetwork support.'
  s.homepage         = 'https://github.com/longypjiangxi/ADFastSDK-iOS'
  s.license          = { :type => 'Proprietary' }
  s.author           = 'ADFast'
  s.source           = { :git => 'https://github.com/longypjiangxi/ADFastSDK-iOS.git', :tag => s.version.to_s }

  s.ios.deployment_target = '15.0'
  s.vendored_frameworks   = 'ADFastSDK.xcframework'
  s.frameworks            = 'UIKit', 'StoreKit', 'AdSupport', 'AdServices', 'AppTrackingTransparency'
end

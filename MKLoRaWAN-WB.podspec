Pod::Spec.new do |s|
  s.name             = 'MKLoRaWAN-WB'
  s.version          = '0.0.1'
  s.summary          = 'A short description of MKLoRaWAN-WB.'
  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC
  s.homepage         = 'https://github.com/lovexiaoxia/MKLoRaWAN-WB'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'lovexiaoxia' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/lovexiaoxia/MKLoRaWAN-WB.git', :tag => s.version.to_s }
  s.ios.deployment_target = '18.0'
  
  # ========== 资源文件 ==========
  s.resource_bundles = {
    'MKLoRaWAN-WB' => ['MKLoRaWAN-WB/Assets/*.png']
  }
  
  # ========== CTMediator 路由层 ==========
  s.subspec 'CTMediator' do |ss|
    ss.source_files = 'MKLoRaWAN-WB/Classes/CTMediator/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'CTMediator'
  end
  
  # ========== 数据库层 ==========
  s.subspec 'DatabaseManager' do |ss|
    ss.source_files = 'MKLoRaWAN-WB/Classes/DatabaseManager/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'FMDB'
  end
  
  # ========== SDK 层 ==========
  s.subspec 'SDK' do |ss|
    ss.source_files = 'MKLoRaWAN-WB/Classes/SDK/**/*.{h,m}'
    ss.dependency 'MKBaseBleModule'
  end
  
  # ========== Target 层 ==========
  s.subspec 'Target' do |ss|
    ss.source_files = 'MKLoRaWAN-WB/Classes/Target/**/*.{h,m}'
    ss.dependency 'MKLoRaWAN-WB/Functions'
  end
  
  # ========== 连接模块 ==========
  s.subspec 'ConnectModule' do |ss|
    ss.source_files = 'MKLoRaWAN-WB/Classes/ConnectModule/**/*.{h,m}'
    ss.dependency 'MKLoRaWAN-WB/SDK'
    ss.dependency 'MKBaseModuleLibrary'
  end
  
  # ========== 扩展工具层 ==========
  s.subspec 'Expand' do |ss|
    ss.source_files = 'MKLoRaWAN-WB/Classes/Expand/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
  end
  
  # ========== 完整功能层（包含所有页面）==========
  s.subspec 'Functions' do |ss|
    ss.source_files = 'MKLoRaWAN-WB/Classes/Functions/**/*.{h,m}'
    
    # 模块内依赖
    ss.dependency 'MKLoRaWAN-WB/SDK'
    ss.dependency 'MKLoRaWAN-WB/DatabaseManager'
    ss.dependency 'MKLoRaWAN-WB/CTMediator'
    ss.dependency 'MKLoRaWAN-WB/ConnectModule'
    ss.dependency 'MKLoRaWAN-WB/Expand'
    
    # 公共依赖
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
    ss.dependency 'MKFilterPagesModule'
    ss.dependency 'HHTransition'
    ss.dependency 'MLInputDodger'
    ss.dependency 'iOSDFULibrary', '4.13.0'
  end
  
end

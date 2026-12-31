# 本地 libwebp 规格，对应官方 GitHub 镜像的 v1.6.0 源码。
# 保留原子模块划分、头文件搜索路径和 types.h 预处理，仅把最低系统版本提升到 Xcode 27 要求。
Pod::Spec.new do |s|
  s.name             = 'libwebp'
  s.version          = '1.6.0'
  s.summary          = 'Library to encode and decode images in WebP format.'
  s.homepage         = 'https://developers.google.com/speed/webp/'
  s.authors          = 'Google Inc.'
  s.license          = { :type => 'BSD', :file => 'COPYING' }
  s.source           = { :git => 'https://github.com/webmproject/libwebp.git', :tag => "v#{s.version}" }

  s.compiler_flags   = '-D_THREAD_SAFE'
  s.requires_arc     = false

  # 最低支持版本对齐 Xcode 27：iOS/tvOS 15、watchOS 9、visionOS 1、macOS 12。
  s.osx.deployment_target     = '12.0'
  s.ios.deployment_target     = '15.0'
  s.tvos.deployment_target    = '15.0'
  s.watchos.deployment_target = '9.0'
  s.visionos.deployment_target = '1.0'

  # 让各子模块能按源码目录解析 webp/*.h 公共头文件。
  s.pod_target_xcconfig = {
    'USER_HEADER_SEARCH_PATHS' => '$(inherited) ${PODS_ROOT}/libwebp/ ${PODS_TARGET_SRCROOT}/'
  }

  s.default_subspecs = 'sharpyuv', 'webp', 'demux', 'mux'
  s.preserve_paths   = 'src'
  # 将 types.h 中的 inttypes.h 替换为 stdint.h，兼容当前工程的头文件搜索环境。
  s.prepare_command  = "sed -i.bak 's/<inttypes.h>/<stdint.h>/g' './src/webp/types.h'"

  s.subspec 'sharpyuv' do |ss|
    ss.preserve_paths       = 'src', 'sharpyuv'
    ss.source_files         = 'sharpyuv/*.{h,c}'
    ss.public_header_files  = 'sharpyuv/sharpyuv.h'
  end

  s.subspec 'webp' do |ss|
    ss.dependency 'libwebp/sharpyuv'
    ss.source_files = [
      'src/webp/decode.h',
      'src/webp/encode.h',
      'src/webp/types.h',
      'src/webp/mux_types.h',
      'src/webp/format_constants.h',
      'src/utils/*.{h,c}',
      'src/dsp/*.{h,c}',
      'src/dec/*.{h,c}',
      'src/enc/*.{h,c}'
    ]
    ss.public_header_files = [
      'src/webp/decode.h',
      'src/webp/encode.h',
      'src/webp/types.h',
      'src/webp/mux_types.h',
      'src/webp/format_constants.h'
    ]
  end

  s.subspec 'demux' do |ss|
    ss.dependency 'libwebp/webp'
    ss.source_files        = 'src/demux/*.{h,c}', 'src/webp/demux.h'
    ss.public_header_files = 'src/webp/demux.h'
  end

  s.subspec 'mux' do |ss|
    ss.dependency 'libwebp/demux'
    ss.source_files        = 'src/mux/*.{h,c}', 'src/webp/mux.h'
    ss.public_header_files = 'src/webp/mux.h'
  end
end

# 官方自 0.64 起不再提供 podspec，复用发布的 CLI 压缩包以保留现有构建集成。
Pod::Spec.new do |s|
  s.name = 'SwiftFormat'
  s.version = '0.64.8'
  s.summary = 'A command-line tool for formatting Swift source code.'
  s.homepage = 'https://github.com/swiftformat/SwiftFormat'
  s.author = 'Nick Lockwood'
  s.license = { :type => 'MIT' }
  s.ios.deployment_target = '15.0'

  # 固定官方发布版本及 SHA-256，确保每次安装使用相同的命令行工具。
  s.source = {
    :http => "https://github.com/swiftformat/SwiftFormat/releases/download/#{s.version}/swiftformat.zip",
    :sha256 => '0e72c4bbd35c795723fcb1d9baf672eecac1a9569fed1bd8afc2f79f0c0ce67b'
  }

  # 延用 Pods/SwiftFormat/CommandLineTool/swiftformat，无需修改 Xcode 构建脚本。
  s.prepare_command = <<-CMD
    mkdir -p CommandLineTool
    mv swiftformat CommandLineTool/swiftformat
    chmod +x CommandLineTool/swiftformat
  CMD

  s.default_subspecs = 'CLI'
  s.subspec 'CLI' do |cli|
    cli.preserve_paths = 'CommandLineTool/swiftformat'
  end
end

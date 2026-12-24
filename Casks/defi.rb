cask "defi" do
  version "0.20.0"
  sha256 "c87dcea4c1f582537241eab38c4e8f6c13442497599d9e260b5dd87e91c4e1c4"

  url "https://github.com/qeude/Defi/releases/download/v#{version}/Defi-v#{version}.zip"
  name "Defi"
  desc "Scrolling window manager"
  homepage "https://github.com/qeude/Defi"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Defi.app"
  binary "#{appdir}/Defi.app/Contents/MacOS/defi"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Defi.app"]
  end

  uninstall_preflight_steps do
    run "Defi.app/Contents/MacOS/defi",
        args: ["service", "disable"], base: :appdir, must_succeed: false
    run "Defi.app/Contents/MacOS/defi",
        args: ["service", "stop"], base: :appdir, must_succeed: false
  end

  uninstall quit: [
    "com.quentin.defi",
    "com.qeude.defi",
  ]

  zap trash: [
    "~/.config/defi",
    "~/Library/Application Support/Defi",
    "~/Library/Caches/com.quentin.defi",
    "~/Library/Caches/com.qeude.defi",
    "~/Library/LaunchAgents/com.quentin.defi.plist",
    "~/Library/LaunchAgents/com.qeude.defi.plist",
    "~/Library/Logs/Defi",
    "~/Library/Logs/Defi.log",
    "~/Library/Preferences/com.quentin.defi.plist",
    "~/Library/Preferences/com.qeude.defi.plist",
    "~/Library/Saved Application State/com.quentin.defi.savedState",
    "~/Library/Saved Application State/com.qeude.defi.savedState",
  ]

  caveats <<~EOS
    Defi is in beta, for macOS 15.4 or newer and Apple Silicon.
    It is signed with a self-signed certificate and is not notarized.
    This Cask removes quarantine from Defi.app to allow it to open.

    Open Defi and grant Accessibility access in System Settings.
    Defi starts managing windows automatically, without a restart.
    Configuration is optional at ~/.config/defi/config.toml.
    To start Defi with macOS, turn on Launch Defi at login in Settings > General.
  EOS
end

cask "deep-switch" do
  version "0.1.1"
  sha256 "b1ca7115ed0a76bca97322192a0b0ab74cc62ac914bb8713ef1817e16f6cfc95"

  url "https://github.com/skyedolyn-sys/deep-switch/releases/download/v#{version}/deep-switch_#{version}_aarch64.dmg"
  name "Deep Switch"
  desc "One-click menu-bar utility to swap AI providers for the Deep Code CLI"
  homepage "https://github.com/skyedolyn-sys/deep-switch"

  # The release is Apple Silicon only (no Intel / universal build yet).
  depends_on arch: :arm64
  # Menu-bar extra + tray APIs match what we ship for; adjust if you support older.
  depends_on macos: :ventura

  app "deep-switch.app"

  # The build is ad-hoc signed with hardened runtime but NOT notarized, so
  # macOS quarantines it on first launch. Clear the quarantine attribute so
  # Homebrew users skip the right-click -> Open dance entirely.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/deep-switch.app"],
                   sudo: false
  end

  zap trash: [
    "~/.deep-switch",
    "~/Library/Application Support/com.deepswitch.app",
    "~/Library/Preferences/com.deepswitch.app.plist",
    "~/Library/Caches/com.deepswitch.app",
    "~/Library/Logs/com.deepswitch.app",
    "~/Library/Saved Application State/com.deepswitch.app.savedState",
  ]
end

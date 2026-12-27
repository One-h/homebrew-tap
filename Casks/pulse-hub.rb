cask "pulse-hub" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.27"
  sha256 arm:   "f6cd6b0f2ad4ddf194b680e075ad86dbbac9de782048dabfb7db3ea4a311f900",
         intel: "ddf80a135ec1143ed1c1c54bfb6e6c7e12a5630164fe16f55e9d115b30824a36"

  url "https://github.com/One-h/pulse-hub/releases/download/v#{version}/Pulse-Hub_#{version}_#{arch}.dmg"
  name "Pulse Hub"
  desc "Desktop canvas for orchestrating local AI coding agents"
  homepage "https://github.com/One-h/pulse-hub"

  depends_on :macos

  app "Pulse Hub.app"

  caveats <<~EOS
    Pulse Hub is not notarized by Apple. Only proceed if you trust the publisher
    and have verified the download. If macOS cannot verify the developer,
    try Open Anyway in System Settings > Privacy & Security after opening the app.

    To manually clear all extended attributes (including quarantine) on this app only:
      xattr -cr "/Applications/Pulse Hub.app"

    Homebrew 7.0.21 rejects --no-quarantine. Only older versions that support it can use:
      brew install --cask --no-quarantine One-h/tap/pulse-hub
  EOS
end

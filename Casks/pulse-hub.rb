cask "pulse-hub" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.26"
  sha256 arm:   "ee52b4439e9a251b3a98dacba73d187b1a1cfa12fc49002862e1fa5cc28a19dd",
         intel: "89045fd791109844f1fd3f3b8d2aec58e7c500c7c138603cb6256dfa671008e2"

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

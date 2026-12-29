cask "cox-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.2.66"
  on_arm do
    sha256 "26585df0170b44dd8d17c4e4d494d3c0a6a268da7f573f89b5bf6f395cfde296"
  end
  on_intel do
    sha256 "da27589fc588f537db68f8de6a2cdaa9ef0b3133c0d1b706c28ab3b01b6462da"
  end

  url "https://github.com/doublepi123/cox/releases/download/desktop-v#{version}/cox-desktop-#{version}-client-only-mac-#{arch}.dmg"
  name "Cox"
  desc "Desktop workspace for coding agents"
  homepage "https://doublepi.dev/"

  livecheck do
    url :url
    regex(/^desktop-v(\d+\.\d+\.\d+)$/i)
    strategy :github_releases
  end

  auto_updates true

  app "Cox.app"

  caveats <<~EOS
    The first local session installs the Cox backend from npm and needs internet access.
    Connecting to a remote server does not install a local backend.
  EOS
end

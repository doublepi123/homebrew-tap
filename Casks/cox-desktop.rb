cask "cox-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.2.68"
  on_arm do
    sha256 "8ba491e9ebdb3e7205dad02b74a88dc8c3ab26c70f8081525aaf403ef2723134"
  end
  on_intel do
    sha256 "935c598b5bb933591a2f5c94a2a21c5659bf035d8fb35ed12e04e58d59981765"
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

cask "cox-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.2.63"
  on_arm do
    sha256 "3fbd0076caee206d75eff23c613cbae8b735a4a86dac43bb06afde083defde3f"
  end
  on_intel do
    sha256 "d66c82d1e20763e9e7bff2a93d27d1472e79af478792a1877a3fea4de99b1c85"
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

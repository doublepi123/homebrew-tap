cask "cox-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.2.67"
  on_arm do
    sha256 "a16480f54d4c7341be817ab8c7d4c6de7243e00a093bd4418c7039b5674f6603"
  end
  on_intel do
    sha256 "051bf5f59a32774b8d2f3ce8019038f481726d2df2902d0b00a42887b6578bb4"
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

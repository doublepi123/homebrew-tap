cask "cox-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.2.65"
  on_arm do
    sha256 "5b14beeb85912b69882cae375647b4f70ce859801a15581e1336b0f7dd72223c"
  end
  on_intel do
    sha256 "30f514e3d787600cf2a6a2ba72d555120c3a71e92a957698b207fa038970fe50"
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

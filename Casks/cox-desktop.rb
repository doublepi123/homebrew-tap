cask "cox-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.2.64"
  on_arm do
    sha256 "f54f0c22a2270b2e9c792025f95b9f3cb13b7cfed78a30ea5edab99dc4e489ac"
  end
  on_intel do
    sha256 "66506ca725a662770487ca03d08c702b4346ebde98094af2762f2afc9e1ceafd"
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

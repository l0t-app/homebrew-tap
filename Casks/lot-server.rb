cask "lot-server" do
  version "0.20.2"
  sha256 "3672f2c04c923cf1730be63c0bfa83072ddcb028a6e71a3d87004cc7f3bc5bed"

  url "https://github.com/l0t-app/releases/releases/download/server-v#{version}/lot-server-darwin-arm64.zip"
  name "l0t server"
  desc "Self-hosted relay for the l0t end-to-end encrypted task list"
  homepage "https://github.com/l0t-app/releases"

  livecheck do
    url :url
    regex(/^server-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on :macos

  binary "lot-server"
end

cask "lot-server" do
  version "0.20.4"
  sha256 "34166d4c4db7ce7246fa0520dca5ce884ccd0ff12f5d01f49770b69194a09864"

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

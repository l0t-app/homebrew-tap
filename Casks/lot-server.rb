cask "lot-server" do
  version "0.20.7"
  sha256 "81f8aa870ca602caa31618daa6384bf035de2b25d6577f5d0b66e704da548ae6"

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

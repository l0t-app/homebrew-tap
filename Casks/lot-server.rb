cask "lot-server" do
  version "0.20.8"
  sha256 "face3264dab755c35f79858e61a42ef53dc7f28ddee88233db165af741a66374"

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

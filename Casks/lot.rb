cask "lot" do
  version "0.90.0"
  sha256 "f33067e9e5605f5eded573350f9c7b082198f3282ff6a837bfca98532f09319e"

  url "https://github.com/l0t-app/releases/releases/download/lot-v#{version}/lot-darwin-arm64.zip"
  name "l0t"
  desc "End-to-end encrypted to-do list: CLI and TUI"
  homepage "https://github.com/l0t-app/releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  binary "lot"
end

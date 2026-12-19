cask "lot" do
  version "0.97.1"
  sha256 "8c9b25c1720395eaf6a6b3ee3940cccd2f9ab70a23fe436dd4c72411a9ee43ba"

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

cask "lot" do
  version "0.89.1"
  sha256 "17d3ef9ea0f3d7825d2a49ae894ab01f5db0d71942af537baa0d5f879bb0da6f"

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

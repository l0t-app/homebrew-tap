cask "lot" do
  version "0.94.1"
  sha256 "de7d36152ddb17441ad954627c107f3f7a455cfb0ac44752bcef25a0fe8c7a8e"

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

cask "lot" do
  version "0.81.0"
  sha256 "d60bf8197cfa0020e1651bb20fa5103edbe5373df3d78bc3a4040f8ed01b0323"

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

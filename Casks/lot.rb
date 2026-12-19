cask "lot" do
  version "0.97.0"
  sha256 "262b29ee7dc3af4fad9776b216ccbde859dbca5d708ca55835c7c504fe09056f"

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

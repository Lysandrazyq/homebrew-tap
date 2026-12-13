cask "tokenfield" do
  version "1.1.2beta1"
  sha256 "b78b94edacba0e2391e48273c6f1421d88ea62d86e49325731ca514268ba0f14"

  url "https://github.com/Lysandrazyq/tokenfield/releases/download/v#{version}/Tokenfield-#{version}-macOS-arm64.dmg"
  name "Tokenfield"
  desc "Local-first menu bar companion for AI coding agents, 5h/7d quotas & GitHub cards"
  homepage "https://lysandrazyq.github.io/tokenfield/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "额度终端.app"

  zap trash: [
    "~/Library/Application Scripts/space.lysandra.quotakeeper",
    "~/Library/Containers/space.lysandra.quotakeeper",
    "~/Library/Preferences/space.lysandra.quotakeeper.plist",
  ]

  caveats <<~EOS
    Tokenfield open-source builds are ad-hoc signed (not Apple notarized).
    If macOS blocks the first launch, open:
      System Settings -> Privacy & Security -> Open Anyway
    Or clear the quarantine attribute in Terminal:
      xattr -dr com.apple.quarantine "/Applications/额度终端.app"
  EOS
end

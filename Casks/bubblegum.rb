cask "bubblegum" do
  version "0.7.0-alpha"
  sha256 "eb166ca9d9d47443d3a322222225f8b933e8b6b0e55f1b8042281c29a59bcc3e"

  url "https://github.com/Bubblegum-sh/bubblegum/releases/download/v#{version}/Bubblegum-#{version}.dmg"
  name "Bubblegum"
  desc "Terminal for Claude Code, Codex and Gemini sessions"
  homepage "https://bubblegum.sh/"

  # github_releases (not github_latest): it also sees releases marked pre-release.
  # The regex keeps suffixes such as "-alpha", which the default one drops.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[\w.]+)?)$/i)
    strategy :github_releases
  end

  depends_on macos: :sonoma

  app "Bubblegum.app"

  zap trash: [
    "~/Library/Application Support/Bubblegum",
    "~/Library/Caches/dev.bubblegum.app",
    "~/Library/HTTPStorages/dev.bubblegum.app",
    "~/Library/Preferences/dev.bubblegum.app.plist",
    "~/Library/Saved Application State/dev.bubblegum.app.savedState",
  ]
end

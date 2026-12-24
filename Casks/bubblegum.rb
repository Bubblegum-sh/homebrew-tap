cask "bubblegum" do
  version "1.0.0"
  sha256 "5fb6d5016b5d6231775334c17e9437c7e3816e3366f9173f4d69cf7af300f29f"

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

  # Bubblegum updates itself (Sparkle, since 0.8.0-alpha); `brew upgrade` leaves it alone unless --greedy.
  auto_updates true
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

cask "odo" do
  version "0.1.0"
  sha256 "473c36732c807b367f2c887041ece756e15aa311e71d7e5c288c91d31992ff78"

  url "https://github.com/kuehlpaul/AI-Dashboard/releases/download/v#{version}/Odo-#{version}.zip"
  name "Odo"
  desc "Menu bar app that summarises your Claude Code usage"
  homepage "https://github.com/kuehlpaul/AI-Dashboard"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Odo.app"

  uninstall quit: "local.odo"

  zap trash: [
    "~/Library/Application Support/Odo",
    "~/Library/Preferences/local.odo.plist",
  ]

  caveats <<~EOS
    Odo is not signed with an Apple developer certificate. The first time you open it,
    macOS blocks it: click "Done", then open System Settings → Privacy & Security and
    click "Open Anyway" next to "Odo was blocked". This is needed only once.

    For the 5-hour window and the weekly limit, set up the status line bridge:
      curl -fsSL https://raw.githubusercontent.com/kuehlpaul/AI-Dashboard/main/scripts/odo-statusline.sh -o ~/.claude/odo-statusline.sh
    and add it to ~/.claude/settings.json as described in
      https://github.com/kuehlpaul/AI-Dashboard#where-the-numbers-come-from
  EOS
end

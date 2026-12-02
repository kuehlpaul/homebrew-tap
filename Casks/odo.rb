cask "odo" do
  version "0.1.2"
  sha256 "1f694af8f4becb2f57a69cd67348528c597c04dc59f67a4eab0377ba2b50d464"

  url "https://github.com/kuehlpaul/odo/releases/download/v#{version}/Odo-#{version}.dmg"
  name "Odo"
  desc "Menu bar app that summarises your Claude Code usage"
  homepage "https://github.com/kuehlpaul/odo"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Odo.app"

  uninstall quit: "local.odo"

  zap trash: [
    "~/Library/Application Support/Odo",
    "~/Library/Preferences/local.odo.plist",
  ]

  caveats <<~EOS
    For the 5-hour window and the weekly limit, set up the status line bridge:
      curl -fsSL https://raw.githubusercontent.com/kuehlpaul/odo/main/scripts/odo-statusline.sh -o ~/.claude/odo-statusline.sh
    and add it to ~/.claude/settings.json as described in
      https://github.com/kuehlpaul/odo#where-the-numbers-come-from
  EOS
end

cask "baton" do
  version "0.3.0"
  sha256 "2ba89735bdd7bcf84e4eac4c4ca6afd7302bb15b4a39b97ac0dbe479eb08082e"

  url "https://github.com/DogukanK/baton/releases/download/v#{version}/baton-#{version}.dmg"
  name "baton"
  desc "Keeps Claude Code and Claude Desktop on whichever Claude account has room"
  homepage "https://baton.kurnaz.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "baton.app"
  binary "#{appdir}/baton.app/Contents/MacOS/baton"

  uninstall launchctl: "dev.baton",
            quit:      "dev.baton.app"

  zap trash: "~/.baton"
end

cask "baton" do
  version "0.5.0"
  sha256 "633a5d0bf09833bc50b38f249230e00362350999d8487e65301bc80862fe4056"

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

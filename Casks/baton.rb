cask "baton" do
  version "0.2.2"
  sha256 "851192fab2188989b7810a5a5e148361e5d4c1c000e9093606785a6af70c528a"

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

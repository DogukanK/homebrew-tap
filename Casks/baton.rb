cask "baton" do
  version "0.4.0"
  sha256 "91c1e7675d67370ba96afbad43e6adc5cf61aa52ee4b97a4db47810a042bef9e"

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

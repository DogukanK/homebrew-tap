cask "baton" do
  version "0.1.0"
  sha256 "a78169e989ce43f1b0748885db01833e567e22dd003aa41a9ec2c8aefc22dfb4"

  url "https://github.com/DogukanK/baton/releases/download/v#{version}/baton-#{version}.dmg"
  name "baton"
  desc "Keeps Claude Code and Claude Desktop on whichever Claude account has room"
  homepage "https://baton.kurnaz.dev"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "baton.app"
  binary "#{appdir}/baton.app/Contents/MacOS/baton"

  uninstall launchctl: "dev.baton",
            quit:      "dev.baton.app"

  zap trash: "~/.baton"
end

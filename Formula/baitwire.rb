class Baitwire < Formula
  desc "Reverse proxy that plants fake secrets and alerts when one comes back"
  homepage "https://baitwire.kurnaz.dev/"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DogukanK/baitwire/releases/download/v0.4.0/baitwire_v0.4.0_darwin_arm64", using: :nounzip
      sha256 "a3e13f815ee4cb3f40215bb0441cc034977ec9928d3e64a75c9cd167f6aa88be"
    else
      url "https://github.com/DogukanK/baitwire/releases/download/v0.4.0/baitwire_v0.4.0_darwin_amd64", using: :nounzip
      sha256 "045c47f164b70ca24249a5ed7a508c86077aee32e13cda243215d57a83abb5b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DogukanK/baitwire/releases/download/v0.4.0/baitwire_v0.4.0_linux_arm64", using: :nounzip
      sha256 "a05232ab08facd0ee8a5e64520165395ddf294de1d140553001415b7964739b1"
    else
      url "https://github.com/DogukanK/baitwire/releases/download/v0.4.0/baitwire_v0.4.0_linux_amd64", using: :nounzip
      sha256 "6702afa5c6627c2ce7bb0d33ad25fd7563d4b629d57edc191db47203d70b7eb3"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "baitwire_v#{version}_#{os}_#{arch}" => "baitwire"
  end

  test do
    assert_match "baitwire v#{version}", shell_output("#{bin}/baitwire version")
    assert_match "confirmed", shell_output("#{bin}/baitwire demo")
  end
end

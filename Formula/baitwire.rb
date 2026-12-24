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
      url "https://github.com/DogukanK/baitwire/releases/download/v0.3.0/baitwire_v0.3.0_darwin_arm64", using: :nounzip
      sha256 "f5dfaa84035f4ee3f43bef6fd15325367152d737b15e5dad73d1749d99494bbe"
    else
      url "https://github.com/DogukanK/baitwire/releases/download/v0.3.0/baitwire_v0.3.0_darwin_amd64", using: :nounzip
      sha256 "76b2ae8b0e20afb0419db525b12626a9963fe2db3fab88fcfabc4323c8a3c4d3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DogukanK/baitwire/releases/download/v0.3.0/baitwire_v0.3.0_linux_arm64", using: :nounzip
      sha256 "2f04fe3cf2f1dad709564ebde643188d3f1d975178699483be09a09315e53b14"
    else
      url "https://github.com/DogukanK/baitwire/releases/download/v0.3.0/baitwire_v0.3.0_linux_amd64", using: :nounzip
      sha256 "295348c33a54f8384478e38eeb20adbdcccf2c2dff7624613ad45edf42191171"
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

class WrappedForClaude < Formula
  desc "Your year with Claude and Claude Code as a tap-through story"
  homepage "https://wrapped.kurnaz.dev"
  version "1.3.0"
  license "MIT"

  livecheck do
    url "https://github.com/DogukanK/wrapped-for-claude"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DogukanK/wrapped-for-claude/releases/download/v#{version}/wrapped-darwin-arm64", using: :nounzip
      sha256 "6c0a8c1fa3a4d390af7f2804b351d7d78c6ae3c54e1c959261de6d80d0f7088e"
    else
      url "https://github.com/DogukanK/wrapped-for-claude/releases/download/v#{version}/wrapped-darwin-amd64", using: :nounzip
      sha256 "0838528cafdb279877120c1a29a355ab93c94d548807fc783382577e216d62b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DogukanK/wrapped-for-claude/releases/download/v#{version}/wrapped-linux-arm64", using: :nounzip
      sha256 "d19fbb55c82233952d188127aaa4c1b852dbcb746f8e8317750e257fe6c204ad"
    else
      url "https://github.com/DogukanK/wrapped-for-claude/releases/download/v#{version}/wrapped-linux-amd64", using: :nounzip
      sha256 "b09f201790dd10af86e5931c8808bb7549e5225158cdef6bac8ab496e7b922d6"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "wrapped-#{os}-#{arch}" => "wrapped-for-claude"
  end

  test do
    out = shell_output("#{bin}/wrapped-for-claude local --dry-run --claude-dir #{testpath} --app-dir #{testpath} --downloads #{testpath}")
    assert_match "Found on this machine", out
  end
end

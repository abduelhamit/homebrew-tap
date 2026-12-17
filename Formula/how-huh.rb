class HowHuh < Formula
  desc "Turn a task into a shell command, or explain one, using Claude"
  homepage "https://github.com/abduelhamit/how-huh"
  url "https://github.com/abduelhamit/how-huh/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f20478aa1a0b159817dffd93cd113a146b4d537ef3d40dcc88295f7599124e07"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X github.com/abduelhamit/how-huh/internal/core.version=v#{version}"
    system "go", "build", *std_go_args(ldflags:, output: bin/"how"), "./cmd/how"
    system "go", "build", *std_go_args(ldflags:, output: bin/"huh"), "./cmd/huh"
  end

  def caveats
    "To put How's commands on your prompt, see https://github.com/abduelhamit/how-huh#shell-wrapper"
  end

  test do
    assert_match "how v#{version}", shell_output("#{bin}/how --version")
  end
end

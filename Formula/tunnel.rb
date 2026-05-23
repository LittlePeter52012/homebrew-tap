class Tunnel < Formula
  desc "Smart SSH tunnel manager with auto network detection and AI diagnostics"
  homepage "https://github.com/LittlePeter52012/tunnel"
  url "https://github.com/LittlePeter52012/tunnel/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  license "MIT"

  def install
    bin.install "bin/tunnel"
    zsh_completion.install "completions/_tunnel"
  end

  test do
    assert_match "tunnel v#{version}", shell_output("#{bin}/tunnel version")
  end
end

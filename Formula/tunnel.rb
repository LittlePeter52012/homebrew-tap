class Tunnel < Formula
  desc "Smart SSH tunnel manager with auto network detection and AI diagnostics"
  homepage "https://github.com/LittlePeter52012/tunnel"
  url "https://github.com/LittlePeter52012/tunnel/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "790da30432d8f59f4fa673a1a8c20f020c57df9e0fbefbb5d66d2e361fdf273f"
  license "MIT"

  def install
    bin.install "bin/tunnel"
    zsh_completion.install "completions/_tunnel"
  end

  test do
    assert_match "tunnel v#{version}", shell_output("#{bin}/tunnel version")
  end
end

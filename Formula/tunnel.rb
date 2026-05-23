class Tunnel < Formula
  desc "Smart SSH tunnel manager with auto network detection and AI diagnostics"
  homepage "https://github.com/LittlePeter52012/tunnel"
  url "https://github.com/LittlePeter52012/tunnel/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "65bf733da698076ec981441b5f2ad0fd72a7161730cceb67ef4ce7e00504cc96"
  license "MIT"

  def install
    bin.install "bin/tunnel"
    zsh_completion.install "completions/_tunnel"
  end

  test do
    assert_match "tunnel v#{version}", shell_output("#{bin}/tunnel version")
  end
end

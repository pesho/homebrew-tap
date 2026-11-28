class Dctether < Formula
  desc "Forward SSH agent, X11 and BROWSER into devcontainer exec sessions"
  homepage "https://github.com/pesho/dctether"
  license "MIT"

  depends_on "devcontainer"

  on_macos do
    on_arm do
      url "https://github.com/pesho/dctether/releases/download/v0.5.1/dctether-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "9441d11a12d3b6b0a8b9c088d5dd592d4a3fda339acdae888788069e7833dd85"
    end
    on_intel do
      url "https://github.com/pesho/dctether/releases/download/v0.5.1/dctether-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "5ed6b2ee128e6844a579b50256a9e93d2abcaa6f9f581f721a68182e5bcc1178"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/pesho/dctether/releases/download/v0.5.1/dctether-0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2a4a11b5570cbca52789b543e7945ee496346b101e29eebd7f4fe702274d322d"
    end
    on_intel do
      url "https://github.com/pesho/dctether/releases/download/v0.5.1/dctether-0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "246b740b7fdca42894ec29f5bc8f0336334982b2a2ed4165bb94c3707a2da907"
    end
  end

  def install
    bin.install "bin/dctether"
    # Static Linux builds copied into containers; found via <prefix>/libexec/dctether.
    (libexec/"dctether").install Dir["libexec/dctether/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dctether --version")
  end
end

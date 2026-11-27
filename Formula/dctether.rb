class Dctether < Formula
  desc "Forward SSH agent, X11 and BROWSER into devcontainer exec sessions"
  homepage "https://github.com/pesho/dctether"
  license "MIT"

  depends_on "devcontainer"

  on_macos do
    on_arm do
      url "https://github.com/pesho/dctether/releases/download/v0.3.0/dctether-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "90a9daf3346dc266e5cd6414d8b48acd22e8f786ccf3e6ed7b0594eb4c0ff8a3"
    end
    on_intel do
      url "https://github.com/pesho/dctether/releases/download/v0.3.0/dctether-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "12363bfac94ce586544226f11a0612e8fe009bf0558df7a20aec927ad14732c3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/pesho/dctether/releases/download/v0.3.0/dctether-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "df74e906d32c0279602ad070f479df981f3e523edb1c262413f3ee0467f46866"
    end
    on_intel do
      url "https://github.com/pesho/dctether/releases/download/v0.3.0/dctether-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f3f7a612cc45d571229364a97aec96335e56f32b7dc8e4f36ec1dd21c314077c"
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

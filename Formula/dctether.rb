class Dctether < Formula
  desc "Forward SSH agent, X11 and BROWSER into devcontainer exec sessions"
  homepage "https://github.com/pesho/dctether"
  license "MIT"

  depends_on "devcontainer"

  on_macos do
    on_arm do
      url "https://github.com/pesho/dctether/releases/download/v0.4.0/dctether-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "0f37436a04630846f11b75662bea3c4daba07549c8260292d57d090efe94cbba"
    end
    on_intel do
      url "https://github.com/pesho/dctether/releases/download/v0.4.0/dctether-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "7aadfa99559a0edba4da3e6a57c56a8df06998a1ee9796580608023225f8fd9d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/pesho/dctether/releases/download/v0.4.0/dctether-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "352790c8f0bc6d7565767916bb8eb205c59e02ca626929b51c085bb2cb75c250"
    end
    on_intel do
      url "https://github.com/pesho/dctether/releases/download/v0.4.0/dctether-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3ca282ff27a741ab7c87ed4a2b3c25c219b822ca8f9a6ec1a1754b373e576948"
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

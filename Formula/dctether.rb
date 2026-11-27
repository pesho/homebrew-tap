class Dctether < Formula
  desc "Forward SSH agent, X11 and BROWSER into devcontainer exec sessions"
  homepage "https://github.com/pesho/dctether"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pesho/dctether/releases/download/v0.1.0/dctether-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "f80df62e237fbd558958d73157cfbd621693d276548514e0cc4e7f795181f7e2"
    end
    on_intel do
      url "https://github.com/pesho/dctether/releases/download/v0.1.0/dctether-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "03826fc5acbf9cebf3bc01db705708063be601f6273d2cb33b8079914cf11617"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/pesho/dctether/releases/download/v0.1.0/dctether-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c2d39f87c7da4828d1a19b6f70188d7d417f5b3387b60d42e0f80853dafd9aa4"
    end
    on_intel do
      url "https://github.com/pesho/dctether/releases/download/v0.1.0/dctether-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ef553a8f438c3b0867711dd102afd7df8033132f7d305331a08fd708c2262616"
    end
  end

  depends_on "devcontainer"

  def install
    bin.install "bin/dctether"
    # Static Linux builds copied into containers; found via <prefix>/libexec/dctether.
    (libexec/"dctether").install Dir["libexec/dctether/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dctether --version")
  end
end

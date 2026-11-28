class Dctether < Formula
  desc "Forward SSH agent, X11 and BROWSER into devcontainer exec sessions"
  homepage "https://github.com/pesho/dctether"
  license "MIT"

  depends_on "devcontainer"

  on_macos do
    on_arm do
      url "https://github.com/pesho/dctether/releases/download/v0.5.0/dctether-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "b95109f6a607c873687ddd78c05786a216ae9b4cfb17812269e20a76a646645b"
    end
    on_intel do
      url "https://github.com/pesho/dctether/releases/download/v0.5.0/dctether-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "e79d61e9933ff2d2180b37d0580dc1682bef2af9a87f0aec5e3b2a1fbf20a6c5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/pesho/dctether/releases/download/v0.5.0/dctether-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b8509a46ee6a20c7a809f62bc5840db7872d845f95d35847588a237325db8724"
    end
    on_intel do
      url "https://github.com/pesho/dctether/releases/download/v0.5.0/dctether-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "791bbeffe4e98049e090484abdfeb09573e2957d7fccfd8afb240e960149092d"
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

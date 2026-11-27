class Dctether < Formula
  desc "Forward SSH agent, X11 and BROWSER into devcontainer exec sessions"
  homepage "https://github.com/pesho/dctether"
  license "MIT"

  depends_on "devcontainer"

  on_macos do
    on_arm do
      url "https://github.com/pesho/dctether/releases/download/v0.4.1/dctether-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "5c56a88807095dd7fb7b124b265a0b4aa0296817dcb7a0c0346bb2a44b6bc185"
    end
    on_intel do
      url "https://github.com/pesho/dctether/releases/download/v0.4.1/dctether-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "b54694e2655d00372e28bf3e5c6f95e46f07e4ed587bd350add7efad9b5ae8e8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/pesho/dctether/releases/download/v0.4.1/dctether-0.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bbc68c5c43275a44db6f36c494203cb2c571f991f9d3acf0de0d1331ee8d99dc"
    end
    on_intel do
      url "https://github.com/pesho/dctether/releases/download/v0.4.1/dctether-0.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "44c3b32601a2de51ad69b446b725177e7b32dcf58ab75df750a646a9cabd6559"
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

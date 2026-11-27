class Dctether < Formula
  desc "Forward SSH agent, X11 and BROWSER into devcontainer exec sessions"
  homepage "https://github.com/pesho/dctether"
  license "MIT"

  depends_on "devcontainer"

  on_macos do
    on_arm do
      url "https://github.com/pesho/dctether/releases/download/v0.2.0/dctether-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "d369002e6616957e68c22ee86f25b9d89612667a34773d295f5f915dd8aefae6"
    end
    on_intel do
      url "https://github.com/pesho/dctether/releases/download/v0.2.0/dctether-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "7b8e4c63ec02606f5619605345154a99cc243990683bdb8bfe208b43edd61935"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/pesho/dctether/releases/download/v0.2.0/dctether-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3551e398b4437f3834f194ad622f779fe656d3a0c361ce79304bd0e9e563c297"
    end
    on_intel do
      url "https://github.com/pesho/dctether/releases/download/v0.2.0/dctether-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a711132d0dbf1da8fc2abae041870f822efc24e2e8c2416b074d1e13f361b44"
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

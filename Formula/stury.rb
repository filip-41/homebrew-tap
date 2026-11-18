class Stury < Formula
  desc "Query engine and lossless editing tool for jq filters across eleven formats"
  homepage "https://github.com/filip-41/stury"
  version "0.2.1"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.2.1/stury-0.2.1-darwin-arm64.tar.gz"
      sha256 "0d252ab649caef8972c7f836a4fde3420e32e896813cad71afb7e53777a12fd6"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.2.1/stury-0.2.1-darwin-amd64.tar.gz"
      sha256 "adf7af921b14ddc5608c857e0b88c16347f81743881c092a572dd730b60333dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.2.1/stury-0.2.1-linux-arm64.tar.gz"
      sha256 "87b7e65c60ed33d53f5c90c0acbab2b2b0e098f7d39e0776b2b80ac56e7a913f"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.2.1/stury-0.2.1-linux-amd64.tar.gz"
      sha256 "c71c3b913d94fa0f55f7dcdd8525779fce8f4a1fcd80e93df185abe7a578c3eb"
    end
  end

  def install
    bin.install "stury"
    man1.install "docs/stury.1"
  end

  test do
    assert_equal "stury-#{version}", shell_output("#{bin}/stury --version").strip
    assert_equal "2", pipe_output("#{bin}/stury .a", '{"a":2}').strip
  end
end

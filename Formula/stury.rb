class Stury < Formula
  desc "Query, schema, and lossless edit tool for 15+ formats (jq, SQL, JSONPath)"
  homepage "https://github.com/filip-41/stury"
  version "0.4.1"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.4.1/stury-0.4.1-darwin-arm64.tar.gz"
      sha256 "1b7878eb3446a76c1eb7f50d8a2d6d08cd78d1c8f4cc70121c729b01c83badf6"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.4.1/stury-0.4.1-darwin-amd64.tar.gz"
      sha256 "6c3becf42939a3fb6c33783b8698c2a649efb3361cb6e905dcb614d8a54450f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.4.1/stury-0.4.1-linux-arm64.tar.gz"
      sha256 "604b2da5b31073d33a6b262b942b2bce0f54f5ae6abfe6eb95fa230760c6f29a"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.4.1/stury-0.4.1-linux-amd64.tar.gz"
      sha256 "16cfc7ac307693e38013c9e613c808c13d10030c73f7fc8058909f12059201ac"
    end
  end

  def install
    bin.install "stury"
    man1.install "docs/stury.1"
  end

  test do
    assert_equal "stury-#{version}", shell_output("#{bin}/stury --version").strip
    assert_equal "2", pipe_output("#{bin}/stury .a", '{"a":2}').strip
    assert_equal "2", pipe_output("#{bin}/stury --jsonpath '$.a'", '{"a":2}').strip
  end
end

class Stury < Formula
  desc "Query, schema, and lossless edit tool for 12+ formats (jq + JSONPath)"
  homepage "https://github.com/filip-41/stury"
  version "0.3.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.3.0/stury-0.3.0-darwin-arm64.tar.gz"
      sha256 "1d269ef947cd20d47a2cd2d4e4104feb5dfd28c31140a75d443eb1b8176e8f98"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.3.0/stury-0.3.0-darwin-amd64.tar.gz"
      sha256 "141a7d84434c45f08ae3a232fccd83c310504acbbc961742aecf8b6f4fd22a3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.3.0/stury-0.3.0-linux-arm64.tar.gz"
      sha256 "22418c90c3697ef1bbd23bd57d8b14cc1fb4bd174aa818bdc2b2409bb1a80556"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.3.0/stury-0.3.0-linux-amd64.tar.gz"
      sha256 "59cfa32873a002004ccfda1d499c4edea04ffc773d33c37d99d54bf63b4b28e2"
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
